#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

version=$(awk '/^version:/ {split($2, parts, "+"); print parts[1]}' pubspec.yaml)
if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Ungültige Release-Version in pubspec.yaml" >&2
  exit 1
fi

flutter pub get --enforce-lockfile
flutter analyze --no-pub
flutter test --no-pub
flutter build web --release --no-pub --no-web-resources-cdn

archive="BlogApp-v${version}-web.zip"
mkdir -p build/release
cd build/web
for file in index.html main.dart.js flutter_bootstrap.js canvaskit/canvaskit.wasm; do
  test -s "$file"
done
# Ein vorhandenes ZIP würde beim Aktualisieren gelöschte Dateien behalten.
rm -f "../release/$archive"
zip -q -r "../release/$archive" . -x '.last_build_id'
cd ../release
unzip -tq "$archive"
shasum -a 256 "$archive" > "$archive.sha256"
shasum -a 256 -c "$archive.sha256"
