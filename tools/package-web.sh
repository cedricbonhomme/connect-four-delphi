#!/bin/sh
# Package the browser version for Sourcehut Pages (or any static host).
#
# Usage: tools/package-web.sh [OUTPUT.tar.gz]     (default: site.tar.gz)
#
# The archive holds web/ with the sounds the game uses in sons/, and
# index.html points to sons/ instead of ../sons/, so the page works at
# the root of the folder it is published to.
set -eu

out=${1:-site.tar.gz}
case $out in /*) ;; *) out=$PWD/$out ;; esac
repo=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cp -r "$repo/web/." "$tmp/"
mkdir -p "$tmp/sons"
for f in drop.wav STUPID.WAV VICTORY.WAV rire.wav COWARD.WAV BYEBYE.WAV Salut.wav; do
    cp "$repo/sons/$f" "$tmp/sons/"
done
sed -i 's#<meta name="sounds" content="../sons/">#<meta name="sounds" content="sons/">#' "$tmp/index.html"
grep -q '<meta name="sounds" content="sons/">' "$tmp/index.html"

tar -C "$tmp" -czf "$out" .
echo "Wrote $out"
