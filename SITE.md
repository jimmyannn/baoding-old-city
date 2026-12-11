# Baoding Old City (保定古城)

GitHub repo: https://github.com/jimmyannn/baoding-old-city
GitHub Pages: https://jimmyannn.github.io/baoding-old-city/
Freebuff Sites: https://baoding-old-city-e2vleb.freebuff.site (project id `bae16663-bc3c-4f61-8d00-efb0b0316d58`)

## Teleport

The page loads `https://ruanhoo.github.io/teleport/teleport.js` and registers as `baoding`.
PR that adds Baoding to the shared city list (and lets cities live outside `ruanhoo.github.io`):
https://github.com/ruanhoo/teleport/pull/1
The page checks that list (cross-origin fetch of `cities.json`) and hides the 🌀 button until `baoding` is in it, so the button never looks broken. `?tele=1` forces it on for local tests.
After the PR is merged and deployed, the button and the in-world portal appear by themselves.

## Layout

- `main` branch — source: `baoding/` (the site) plus `worker.js` and `sites.manifest.json` for the Freebuff Sites deploy.
- `gh-pages` branch — exactly the files GitHub Pages serves (`index.html`, `city.js`, `city.css`, `strings.js`, `js/`). GitHub Pages builds from this branch, folder `/`.

## Change the site

1. Edit the files in `baoding/` on `main` and push.
2. Copy the same files to the `gh-pages` branch (root) and push. Pages rebuilds in about a minute.
3. To update the Freebuff Sites copy, run a new deploy with `sites.manifest.json`.

## Files

- `baoding/js/data.js` — places (sights + food). Add an object here to add a place.
- `baoding/js/i18n.js` — Chinese descriptions for those places.
- `baoding/city.js` — map geometry: wall, gates, roads, districts.
- `baoding/strings.js` — UI text (EN / 中文).
