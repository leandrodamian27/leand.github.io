LEAND — PORTFOLIO AUDIOVISUAL
Versión 27

INICIO RÁPIDO
1. Extraé todo el ZIP en una carpeta.
2. Hacé doble clic en DESCARGAR_FOTOS.bat.
3. El script descarga las 13 fotos de perfil, las guarda en assets/instagram y actualiza index.html para que use archivos locales.
4. Abrí index.html para revisar el portfolio.

Se intentan primero las imágenes públicas recuperadas de Instagram. Si una URL directa ya no está disponible, el script usa Unavatar solo como respaldo durante la descarga. Si las 13 fotos se guardan correctamente, elimina ese respaldo del HTML y borra el archivo temporal sources.json: el portfolio queda sin dependencia de Unavatar para los avatares. Si alguna no se puede descargar, la cuenta conserva el respaldo online y queda indicada en la ventana.

PUBLICACIÓN EN GITHUB PAGES
Después de ejecutar el BAT, subí index.html y la carpeta assets/instagram. Conservá la estructura de carpetas. Los enlaces de las colaboraciones siguen abriendo los perfiles originales de Instagram.
