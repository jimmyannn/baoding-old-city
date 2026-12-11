#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

TOKEN=$(printf 'protocol=https\nhost=github.com\n\n' | git credential fill | sed -n 's/^password=//p')
AUTH="AUTHORIZATION: basic $(printf 'x-access-token:%s' "$TOKEN" | base64 -w0)"
OWNER=jimmyannn
REPO=baoding-old-city
API=https://api.github.com

echo "== create repo =="
cat > /tmp/repo.json <<'JSON'
{"name":"baoding-old-city","description":"卡通风格的保定古城互动地图：城墙、四门、直隶总督署、古莲花池、西大街和街头美食","public":true,"has_issues":true,"has_wiki":false}
JSON
CODE=$(curl -s -o /tmp/repo-create.json -w '%{http_code}' -X POST "$API/user/repos" \
  -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github+json" \
  --data-binary @/tmp/repo.json)
echo "repo create HTTP $CODE"
if [ "$CODE" != "201" ] && [ "$CODE" != "422" ]; then cat /tmp/repo-create.json; exit 1; fi

echo "== git main =="
if [ ! -d .git ]; then git init -q -b main; fi
git add -A
git -c user.name="jimmyannn" -c user.email="119300016+jimmyannn@users.noreply.github.com" \
  commit -q -m "Baoding old-city cartoon map

Interactive walled-city page with 21 sights and food places, route planner, day cycle and EN/中文.

🤖 Generated with Codebuff
Co-Authored-By: Codebuff <noreply@codebuff.com>" || true
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$OWNER/$REPO.git"
git -c http.https://github.com/.extraheader="$AUTH" push -u origin main

echo "== gh-pages =="
TMP=$(mktemp -d)
cp -r baoding/. "$TMP"/
cd "$TMP"
git init -q -b gh-pages
touch .nojekyll
git add -A
git -c user.name="jimmyannn" -c user.email="119300016+jimmyannn@users.noreply.github.com" \
  commit -q -m "Build GitHub Pages site

🤖 Generated with Codebuff
Co-Authored-By: Codebuff <noreply@codebuff.com>"
git -c http.https://github.com/.extraheader="$AUTH" push "https://github.com/$OWNER/$REPO.git" gh-pages

echo "== enable pages =="
CODE=$(curl -s -o /tmp/pages.json -w '%{http_code}' -X POST "$API/repos/$OWNER/$REPO/pages" \
  -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github+json" \
  -d '{"source":{"branch":"gh-pages","path":"/"}}')
echo "pages create HTTP $CODE"
cat /tmp/pages.json | head -c 400; echo
