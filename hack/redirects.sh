#!/usr/bin/env bash
# Writes a page to $1 for each docs page, redirecting to the same page on the new site.
set -euo pipefail
new=https://nodenap.pages.dev/
page() { # page <file> <path on the new site>
  mkdir -p "$(dirname "$1")"
  cat >"$1" <<HTML
<!doctype html>
<meta charset="utf-8">
<title>nodenap has moved</title>
<link rel="canonical" href="$new$2">
<script>location.replace("$new$2" + location.search + location.hash)</script>
<noscript><meta http-equiv="refresh" content="0; url=$new$2"></noscript>
<p>nodenap's docs have moved to <a href="$new$2">$new$2</a>.</p>
HTML
}
page "$1/index.html" ""
page "$1/404.html" ""
for doc in docs/*.md; do
  name=$(basename "$doc" .md)
  [ "$name" = index ] || page "$1/$name/index.html" "$name/"
done
