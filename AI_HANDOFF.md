# AI handoff — leand. audiovisual portfolio

This file contains public, non-sensitive project instructions for future assistants working on this repository. It intentionally contains no personal contact details, credentials, tokens, private URLs, or confidential information.

## Project purpose
Maintain a fast, minimal, video-first audiovisual portfolio for the leand. brand. The site is hosted from this repository and uses the domain configured by the owner.

## Working rules
- Before editing, fetch the latest `index.html` and use its current blob SHA. Never work from a stale local copy.
- Do not publish changes unless the owner explicitly requests or approves them.
- When adding a video, check its YouTube ID to avoid adding the same video twice.
- Add new work only to the general catalog inside the `#trabajos` section. Do not count or treat the separate featured-work section as catalog entries.
- Preserve the existing HTML structure, CSS, layout, filters, and visual design. For a catalog addition, make only the smallest necessary HTML change.
- Never invent titles, dates, view counts, durations, credits, roles, or other metadata. Verify public metadata or ask the owner when needed.
- Use the owner's supplied screenshots as the source of truth for visible title/date/count details.
- A person's name appearing in a video title does not prove that the video belongs to or was produced for that person.
- Do not delete apparent duplicates based only on matching titles. Different YouTube IDs may represent different uploads.
- Do not change existing credits or roles without approval.
- After publishing, report exactly what changed. Allow a few minutes for the hosting/CDN cache to update.

## Catalog conventions
- Every video has one category; do not duplicate a work across categories.
- Fitness work is generally credited as Camera Operator unless an existing classification or the owner specifies otherwise.
- Posing / posing competition work is generally credited as Audio and Video Technician.
- Freeflow live-program entries have a provisional Audio and Video Technician role; verify before changing.
- Do not include 7SIFF or Santas Peleas in credits.
- Views below 1,000 may be hidden visually while remaining in the underlying metadata for sorting.
- Keep existing channel/client naming conventions consistent with nearby cards.

## Collaborators
- Add collaborators only when requested by the owner.
- Use the exact Instagram handle supplied by the owner and link directly to the profile.
- Use a genuine, publicly accessible profile image when available. If the image source is unreliable or cannot be verified, use the existing initials fallback rather than a guessed or unrelated image.
- Update the displayed collaborator count when adding a profile.

## Design constraints
- Visual direction: minimal, fast, video-first; black, white, and red; thumbnails should lead.
- Main navigation: Inicio, Trabajos, Sobre mí, Contacto.
- Keep filters within Trabajos. Do not add a sidebar category menu or a separate “Formatos” section.
- Emphasize camera work and audiovisual recording for YouTube.
- Do not redesign or reorganize the site while performing routine catalog updates.

## Privacy and security
- This file is intentionally plain text because it contains only public project workflow guidance.
- Never add passwords, API keys, access tokens, private contact details, personal records, or confidential client information to this public repository.
- Do not treat obfuscation or encryption as a substitute for keeping secrets out of a public repository.
