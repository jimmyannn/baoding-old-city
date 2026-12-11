# Baoding Old City (保定古城)

GitHub repo: https://github.com/jimmyannn/baoding-old-city
GitHub Pages: https://jimmyannn.github.io/baoding-old-city/
Freebuff Sites: https://baoding-old-city-e2vleb.freebuff.site (project id `bae16663-bc3c-4f61-8d00-efb0b0316d58`)

## Teleport

The page loads its own copy of the Teleport client from `teleport/teleport.js` and registers as `baoding`.
It always opens the copy of the hub in `teleport/`, because the shared hub at https://ruanhoo.github.io/teleport/ only accepts pages on its own site.
`teleport/cities.json` is the shared list, so the 🌀 button and the in-world portal work.
PR that adds Baoding to the shared list and narrows the origin checks to listed cities:
https://github.com/ruanhoo/teleport/pull/1
It is merged, so other cities can now send visitors here. Update `teleport/cities.json` when the shared list changes.

## Layout

- `main` branch — source: `baoding/` (the site) plus `worker.js` and `sites.manifest.json` for the Freebuff Sites deploy.
- `gh-pages` branch — exactly the files GitHub Pages serves (`index.html`, `city.js`, `city.css`, `strings.js`, `js/`, `teleport/`). GitHub Pages builds from this branch, folder `/`.

## Change the site

1. Edit the files in `baoding/` on `main` and push.
2. Copy the same files to the `gh-pages` branch (root) and push. Pages rebuilds in about a minute.
3. To update the Freebuff Sites copy, run a new deploy with `sites.manifest.json`.

## Files

- `baoding/js/data.js` — places (sights + food). Add an object here to add a place.
- `baoding/js/i18n.js` — Chinese descriptions for those places.
- `baoding/city.js` — map geometry: wall, gates, roads, districts.
- `baoding/strings.js` — UI text (EN / 中文).
