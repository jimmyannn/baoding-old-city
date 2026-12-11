# Baoding Old City (保定古城)

GitHub repo: https://github.com/jimmyannn/baoding-old-city
GitHub Pages: https://jimmyannn.github.io/baoding-old-city/
Freebuff Sites: https://baoding-old-city-e2vleb.freebuff.site (project id `bae16663-bc3c-4f61-8d00-efb0b0316d58`)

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
