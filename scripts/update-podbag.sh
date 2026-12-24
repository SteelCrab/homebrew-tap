#!/bin/sh
# Set Formula/podbag.rb and Casks/podbag-desktop.rb to a Podbag release.
#   scripts/update-podbag.sh [VERSION]   (default: the latest release)
# The checksums come from the release's SHA256SUMS. An older release than the current one
# changes nothing. Nothing is written when a file is missing from the release.
set -eu
cd "$(dirname "$0")/.."
releases=https://github.com/SteelCrab/podbag/releases
formula=Formula/podbag.rb
cask=Casks/podbag-desktop.rb

fail() {
  echo "update-podbag: $*" >&2
  exit 1
}
get() { curl -fsSL --proto '=https' --max-time 60 "$@"; }

new=${1:-}
if [ -z "$new" ]; then
  latest=$(get -o /dev/null -w '%{url_effective}' "$releases/latest") || fail "cannot read the latest release"
  new=${latest##*/v}
fi
echo "$new" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || fail "not a release version: $new"

# The older of the two current versions, so a half-done update is finished.
in_formula=$(sed -n 's|.*/download/v\([0-9.]*\)/.*|\1|p' "$formula" | sort -V | head -n 1)
in_cask=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")
[ -n "$in_formula" ] && [ -n "$in_cask" ] || fail "cannot read the current versions"
old=$(printf '%s\n%s\n' "$in_formula" "$in_cask" | sort -V | head -n 1)
if [ "$(printf '%s\n%s\n' "$old" "$new" | sort -V | tail -n 1)" = "$old" ]; then
  echo "Podbag $old is up to date (release: $new)"
  exit 0
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
get -o "$tmp/sums" "$releases/download/v$new/SHA256SUMS" || fail "v$new has no SHA256SUMS"

# In the formula, each sha256 line follows its url line.
awk -v new="$new" '
  NR == FNR { sum[$2] = $1; next }
  $1 == "url" && /\/download\/v/ {
    sub(/\/download\/v[0-9.]+\//, "/download/v" new "/")
    file = $2; gsub(/"/, "", file); sub(/.*\//, "", file)
  }
  $1 == "sha256" {
    if (sum[file] !~ /^[0-9a-f]+$/ || length(sum[file]) != 64) {
      print "update-podbag: no checksum for " file > "/dev/stderr"; exit 1
    }
    sub(/"[0-9a-f]*"/, "\"" sum[file] "\"")
  }
  { print }
' "$tmp/sums" "$formula" > "$tmp/formula" || exit 1

awk -v new="$new" -v file=podbag-desktop-aarch64-macos.dmg '
  NR == FNR { sum[$2] = $1; next }
  $1 == "version" { sub(/"[0-9.]*"/, "\"" new "\"") }
  $1 == "sha256" {
    if (sum[file] !~ /^[0-9a-f]+$/ || length(sum[file]) != 64) {
      print "update-podbag: no checksum for " file > "/dev/stderr"; exit 1
    }
    sub(/"[0-9a-f]*"/, "\"" sum[file] "\"")
  }
  { print }
' "$tmp/sums" "$cask" > "$tmp/cask" || exit 1

cat "$tmp/formula" > "$formula"
cat "$tmp/cask" > "$cask"
echo "Updated Podbag $old to $new"
