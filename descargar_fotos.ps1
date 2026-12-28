$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$root = $PSScriptRoot
$assets = Join-Path $root 'assets\instagram'
$indexPath = Join-Path $root 'index.html'
$sourcesPath = Join-Path $assets 'sources.json'
New-Item -ItemType Directory -Force -Path $assets | Out-Null
if (!(Test-Path $indexPath)) { throw 'No encuentro index.html. Ejecutá este archivo desde la carpeta del portfolio.' }
if (!(Test-Path $sourcesPath)) { throw 'No encuentro assets\instagram\sources.json.' }
$profiles = Get-Content -Raw -Encoding UTF8 $sourcesPath | ConvertFrom-Json
$html = [IO.File]::ReadAllText($indexPath, [Text.Encoding]::UTF8)
$success = 0
$failed = @()
function Get-ImageExtension([string]$path) {
  $b = [IO.File]::ReadAllBytes($path)
  if ($b.Length -ge 3 -and $b[0] -eq 0xFF -and $b[1] -eq 0xD8 -and $b[2] -eq 0xFF) { return 'jpg' }
  if ($b.Length -ge 8 -and $b[0] -eq 0x89 -and $b[1] -eq 0x50 -and $b[2] -eq 0x4E -and $b[3] -eq 0x47) { return 'png' }
  if ($b.Length -ge 12 -and [Text.Encoding]::ASCII.GetString($b,0,4) -eq 'RIFF' -and [Text.Encoding]::ASCII.GetString($b,8,4) -eq 'WEBP') { return 'webp' }
  if ($b.Length -ge 6 -and [Text.Encoding]::ASCII.GetString($b,0,3) -eq 'GIF') { return 'gif' }
  if ($b.Length -ge 12 -and [Text.Encoding]::ASCII.GetString($b,4,4) -eq 'ftyp') { return 'avif' }
  throw 'El servidor no devolvió una imagen JPG, PNG, WEBP, GIF o AVIF.'
}
foreach ($profile in $profiles) {
  $handle = [string]$profile.username
  $temp = Join-Path $assets ($handle + '.download')
  $downloaded = $false
  $sourcesToTry = @([string]$profile.url, ('https://unavatar.io/instagram/' + $handle))
  foreach ($source in $sourcesToTry) {
    try {
      if (Test-Path $temp) { Remove-Item -Force $temp }
      Invoke-WebRequest -Uri $source -OutFile $temp -MaximumRedirection 8 -TimeoutSec 35 -UseBasicParsing -UserAgent 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120 Safari/537.36' -Headers @{ Referer = 'https://www.instagram.com/' }
      $ext = Get-ImageExtension $temp
      $file = $handle + '.' + $ext
      $target = Join-Path $assets $file
      Get-ChildItem -Path $assets -File -Filter ($handle + '.*') | Where-Object { $_.Name -ne ($handle + '.download') -and $_.Name -ne 'sources.json' } | Remove-Item -Force -ErrorAction SilentlyContinue
      Move-Item -Force $temp $target
      $pattern = '(?s)<img\b(?=[^>]*\bdata-profile="' + [regex]::Escape($handle) + '")[^>]*>'
      $match = [regex]::Match($html, $pattern)
      if ($match.Success) {
        $tag = $match.Value
        $tag = [regex]::Replace($tag, '\bsrc="[^"]*"', ('src="assets/instagram/' + $file + '"'))
        $tag = [regex]::Replace($tag, '\s+data-fallback="[^"]*"', '')
        $html = $html.Substring(0,$match.Index) + $tag + $html.Substring($match.Index + $match.Length)
      }
      Write-Host ('OK  @' + $handle + ' -> ' + $file) -ForegroundColor Green
      $success++
      $downloaded = $true
      break
    } catch {
      Write-Host ('Intento fallido para @' + $handle + ': ' + $_.Exception.Message) -ForegroundColor DarkYellow
    }
  }
  if (!$downloaded) { $failed += $handle; if (Test-Path $temp) { Remove-Item -Force $temp } }
}
if ($success -eq $profiles.Count) {
  $html = [regex]::Replace($html, '(?s)\s*<div class="avatar-credit">.*?</div>', '')
  Write-Host 'Las 13 fotos quedaron guardadas localmente. Se quitó la referencia a Unavatar del sitio.' -ForegroundColor Green
} else {
  Write-Host ('Se guardaron ' + $success + ' de ' + $profiles.Count + '. Las restantes conservarán el respaldo online.') -ForegroundColor Yellow
  Write-Host ('Pendientes: ' + ($failed -join ', ')) -ForegroundColor Yellow
}
[IO.File]::WriteAllText($indexPath, $html, (New-Object Text.UTF8Encoding($false)))
if ($success -eq $profiles.Count -and (Test-Path $sourcesPath)) { Remove-Item -Force $sourcesPath }
Write-Host 'Listo. Abrí index.html para revisar el portfolio.' -ForegroundColor Cyan
