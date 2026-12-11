#!/usr/bin/env bash
# PUBLICAR yoiber.com EN CLOUDFLARE (11/12/2026)
# ================================================================================================
#   bash herramientas/publicar.sh
#
# Construye y sube dist al Worker `yoiber-com` (wrangler.jsonc), y el Worker que redirige www y
# yoiber.dev. Publica LO QUE HAY EN LA CARPETA: para lo que ve la gente, estar en `main`.
# La primera vez: `npx wrangler login`. En Windows, con el bash de Git y no el de WSL:
#   & "C:\Program Files\Git\bin\bash.exe" herramientas/publicar.sh
#
# LO QUE SE QUEDÓ EN EL SERVIDOR: la analítica (Umami) y el flujo de n8n del formulario de contacto.
# /stats.js se sirve vacío para que las páginas no pidan algo que no existe; el formulario contesta
# «no se pudo enviar» y la página enseña el correo, hasta que se rehaga.
set -euo pipefail
cd "$(dirname "$0")/.."

npm run build
cp herramientas/cloudflare/_headers dist/_headers
printf '/* analitica apagada: el servidor de Umami ya no existe (11/12/2026) */\n' > dist/stats.js

grandes=$(find dist -type f -size +25M)
[ -z "$grandes" ] || { echo "pasan de 25 MiB y Cloudflare no los acepta:" >&2; echo "$grandes" >&2; exit 1; }

# Con la sesión de `wrangler login`, no con un CLOUDFLARE_API_TOKEN que haya en el entorno.
env -u CLOUDFLARE_API_TOKEN npx --yes wrangler@4 deploy
env -u CLOUDFLARE_API_TOKEN npx --yes wrangler@4 deploy --config wrangler.redirige.jsonc
