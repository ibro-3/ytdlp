#!/usr/bin/env bash
# Build and package a relocatable, self-contained Linux x64 tarball.
set -euo pipefail

cd "$(dirname "$0")/.."

VERSION=$(grep -m1 '^version:' pubspec.yaml | awk '{print $2}' | cut -d+ -f1)
NAME="snarf-${VERSION}-linux-x64"
STAGE="dist/${NAME}"

echo "Fetching engine binaries..."
./tool/setup_binaries.sh

echo "Building Linux release bundle..."
flutter build linux --release

rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -a build/linux/x64/release/bundle/. "$STAGE/"
cp README.md LICENSE THIRD_PARTY_NOTICES.md "$STAGE/"
cp linux/res/snarf.png linux/res/snarf.desktop "$STAGE/"

# The Flutter install rule copies bin/ when the binaries are present; copy it
# explicitly as well so packaging never depends on CMake install ordering.
mkdir -p "$STAGE/bin" "$STAGE/licenses"
cp -a bin/yt-dlp bin/ffmpeg bin/aria2c "$STAGE/bin/"
cp -a bin/licenses/. "$STAGE/licenses/"

cat > "$STAGE/README-RELEASE.txt" <<EOF
Snarf ${VERSION} (Linux x64)

Run:
  ./snarf

yt-dlp, ffmpeg and aria2c are bundled in bin/; nothing else needs to be
installed. The bundled lib/ and data/ directories must stay next to the
snarf binary.

aria2c is opt-in: enable "Use aria2c downloader" in Settings for multi-connection
downloads. Fragmented DASH/HLS formats always use yt-dlp's native downloader.

To install the launcher, copy snarf.desktop to
~/.local/share/applications/ and snarf.png to
~/.local/share/icons/hicolor/192x192/apps/, then adjust its Exec path.

See THIRD_PARTY_NOTICES.md for bundled third-party license information.
EOF

tar -czf "dist/${NAME}.tar.gz" -C dist "$NAME"
echo "Created dist/${NAME}.tar.gz"
