#!/usr/bin/env bash
# Builds installable theme zips into dist/:
#   dist/Apple.zip       -> Apple/       (light theme)
#   dist/Apple-Dark.zip  -> Apple-Dark/  (dark theme)
# Each zip holds one folder to pick in Mailspring's "Install Theme...".
#
# Used by .github/workflows/release.yml; also runs locally (falls back to
# Windows' bsdtar when `zip` isn't installed).
set -euo pipefail
cd "$(dirname "$0")"

node build.js --check

rm -rf dist
mkdir -p dist/stage/Apple dist/stage/Apple-Dark
cp -r apple-light/package.json apple-light/styles README.md dist/stage/Apple/
cp -r apple-dark/package.json apple-dark/styles dist/stage/Apple-Dark/
cp README.md dist/stage/Apple-Dark/

make_zip() { # <zip name> <folder>
  if command -v zip >/dev/null 2>&1; then
    (cd dist/stage && zip -qr "../$1" "$2")
  else
    (cd dist/stage && /c/Windows/System32/tar.exe -a -cf "../$1" "$2")
  fi
}
make_zip Apple.zip Apple
make_zip Apple-Dark.zip Apple-Dark
rm -rf dist/stage

ls -l dist
