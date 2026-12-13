#!/bin/sh
# Points Casks/cocobox.rb at a release: its version and both DMGs' sha256 (Apple Silicon, Intel).
# Usage: ./bump.sh <version>    once that version's DMGs are live; then: git commit -am "cocobox <version>" && git push
set -eu
cd "$(dirname "$0")"
V=${1:?usage: ./bump.sh <version>}
case "$V" in [0-9]*.[0-9]*.[0-9]*) ;; *) echo "bump.sh: bad version '$V'" >&2; exit 1 ;; esac
sha() {
  S=$(curl -sfL "$1" | shasum -a 256 | cut -d' ' -f1)
  # sha256 of empty input = download failed
  [ "$S" != e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 ] || { echo "bump.sh: $1 not found" >&2; exit 1; }
  echo "$S"
}
# Both before touching the cask, so a missing DMG leaves it as it was.
ARM=$(sha "https://releases.cocobox.io/darwin-aarch64/Cocobox_${V}_aarch64.dmg")
INTEL=$(sha "https://releases.cocobox.io/darwin-x86_64/Cocobox_${V}_x64.dmg")
sed -i.bak -e "s/^  version \".*\"/  version \"$V\"/" \
  -e "/^  on_arm do/,/^  end/s/sha256 \".*\"/sha256 \"$ARM\"/" \
  -e "/^  on_intel do/,/^  end/s/sha256 \".*\"/sha256 \"$INTEL\"/" Casks/cocobox.rb && rm Casks/cocobox.rb.bak
echo "$V"
