#!/usr/bin/env bash
# Point Formula/rx.rb at a version of @chrismessina/raycast-harness on npm.
#   usage: scripts/bump-rx.sh [version]   (default: npm's latest)
# The tarball must match the sha512 npm lists for that version, or nothing is written.
# Leaves the formula unchanged when it already has that version.
set -euo pipefail

formula="$(cd "$(dirname "$0")/.." && pwd)/Formula/rx.rb"
registry="https://registry.npmjs.org/@chrismessina/raycast-harness"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL --retry 3 "$registry/${1:-latest}" -o "$tmp/meta.json"
version="$(jq -er .version "$tmp/meta.json")"
integrity="$(jq -er .dist.integrity "$tmp/meta.json")"
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "not a release version: $version" >&2; exit 1; }

url="$registry/-/raycast-harness-$version.tgz"
if grep -qF "url \"$url\"" "$formula"; then
  echo "rx $version is already in the formula"
  exit 0
fi

curl -fsSL --retry 3 "$url" -o "$tmp/rx.tgz"
actual="sha512-$(openssl dgst -sha512 -binary "$tmp/rx.tgz" | openssl base64 -A)"
[[ "$actual" == "$integrity" ]] || { echo "checksum mismatch for $url" >&2; exit 1; }
sha256="$(openssl dgst -sha256 -r "$tmp/rx.tgz" | cut -d' ' -f1)"

sed -E -e "s|^  url \".*\"|  url \"$url\"|" -e "s|^  sha256 \".*\"|  sha256 \"$sha256\"|" "$formula" > "$tmp/rx.rb"
cat "$tmp/rx.rb" > "$formula"
echo "rx $version"
