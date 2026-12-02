#!/bin/bash
# Publie le document Dialer sur GitHub Pages
# Usage: bash publish.sh

cd "$(dirname "$0")"

# Sync source → index.html (deja avec les bons chemins)
cp dialer-projet.html index.html

# Push
git add index.html css/ fonts/
git commit -m "Update Dialer — $(date +'%Y-%m-%d %H:%M')"
git push origin master

echo "Site live: https://dev-qwanyx.github.io/dialer/"
