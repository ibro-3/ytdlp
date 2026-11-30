#!/usr/bin/env bash
# Fetch the desktop engine binaries: yt-dlp, ffmpeg and aria2c.
# Run once before building/running on Linux, or before packaging a release.
# Binaries are intentionally NOT committed to the repository.
set -euo pipefail

cd "$(dirname "$0")/.."
mkdir -p bin/licenses/ffmpeg bin/licenses/aria2

FORCE=0
for arg in "$@"; do
  case "$arg" in
    --force | -f) FORCE=1 ;;
    *)
      echo "Unknown argument: $arg" >&2
      echo "Usage: $0 [--force]" >&2
      exit 2
      ;;
  esac
done

# Pinned versions make release bundles reproducible. The pinned yt-dlp is
# newer than 2026.06.09, which removed aria2c support for fragmented manifests
# after GHSA-vx4q-3cr2-7cg2.
YTDLP_VERSION='2026.11.23'
ARIA2_VERSION='1.37.0'
ARIA2_ZIP_SHA256='e0a09b12ef67f35f8a8e4fdddbec851d235b7c31da549d0578bff459032b499a'
FFMPEG_URL='https://johnvansickle.com/ffmpeg/releases/ffmpeg-release-amd64-static.tar.xz'

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

fetch() {
  # fetch <url> <destination>: skip an existing destination unless --force.
  local url="$1" dest="$2"
  if [[ -f "$dest" && "$FORCE" -eq 0 ]]; then
    echo "Already present: $dest"
    return 1
  fi
  echo "Downloading $url..."
  curl -fL --retry 3 --connect-timeout 15 -o "$dest" "$url"
}

install_ytdlp() {
  if [[ -x bin/yt-dlp && "$FORCE" -eq 0 ]]; then
    local version
    version="$(bin/yt-dlp --version 2>/dev/null || true)"
    if [[ -n "$version" && "$(printf '%s\n' "$version" 2026.06.09 | sort -V | head -1)" == "$version" && "$version" != "2026.06.09" ]]; then
      echo "WARNING: bin/yt-dlp $version has the aria2c manifest vulnerability;" >&2
      echo "         re-run with --force to upgrade." >&2
    fi
    echo "Already present: bin/yt-dlp ($version)"
    return
  fi
  local base="https://github.com/yt-dlp/yt-dlp/releases/download/$YTDLP_VERSION"
  fetch "$base/SHA2-256SUMS" "$WORK/SHA2-256SUMS" || true
  local expected
  expected="$(awk '$2 == "yt-dlp_linux" { print $1 }' "$WORK/SHA2-256SUMS")"
  if [[ -z "$expected" ]]; then
    echo "Could not find the yt-dlp_linux checksum." >&2
    exit 1
  fi
  fetch "$base/yt-dlp_linux" "$WORK/yt-dlp_linux" || true
  echo "$expected  $WORK/yt-dlp_linux" | sha256sum -c -
  mv "$WORK/yt-dlp_linux" bin/yt-dlp
  chmod +x bin/yt-dlp
  echo "Installed: bin/yt-dlp ($(bin/yt-dlp --version))"
}

install_ffmpeg() {
  if [[ -x bin/ffmpeg && -f bin/licenses/ffmpeg/GPLv3.txt && "$FORCE" -eq 0 ]]; then
    echo "Already present: bin/ffmpeg"
    return
  fi
  local archive="$WORK/ffmpeg-release-amd64-static.tar.xz"
  fetch "$FFMPEG_URL.md5" "$WORK/ffmpeg.md5" || true
  fetch "$FFMPEG_URL" "$archive" || true
  if [[ -f "$archive" ]]; then
    (cd "$WORK" && md5sum -c ffmpeg.md5)
    mkdir -p "$WORK/ffmpeg-extract"
    tar -xJf "$archive" -C "$WORK/ffmpeg-extract" \
      --strip-components=1 --wildcards \
      '*/ffmpeg' '*/GPLv3.txt' '*/readme.txt'
    mv "$WORK/ffmpeg-extract/ffmpeg" bin/ffmpeg
    chmod +x bin/ffmpeg
    cp "$WORK/ffmpeg-extract/GPLv3.txt" bin/licenses/ffmpeg/GPLv3.txt
    cp "$WORK/ffmpeg-extract/readme.txt" bin/licenses/ffmpeg/readme.txt
  fi
  echo "Installed: bin/ffmpeg ($(bin/ffmpeg -version | head -1))"
}

install_aria2() {
  if [[ -x bin/aria2c && -f bin/licenses/aria2/COPYING && "$FORCE" -eq 0 ]]; then
    echo "Already present: bin/aria2c"
    return
  fi
  local zip="$WORK/aria2.zip"
  fetch "https://github.com/abcfy2/aria2-static-build/releases/download/$ARIA2_VERSION/aria2-x86_64-linux-musl_static.zip" "$zip" || true
  if [[ -f "$zip" ]]; then
    echo "$ARIA2_ZIP_SHA256  $zip" | sha256sum -c -
    unzip -oq "$zip" -d "$WORK/aria2"
    mv "$WORK/aria2/aria2c" bin/aria2c
    chmod +x bin/aria2c
    fetch "https://raw.githubusercontent.com/aria2/aria2/release-$ARIA2_VERSION/COPYING" \
      bin/licenses/aria2/COPYING || true
  fi
  echo "Installed: bin/aria2c ($(bin/aria2c --version | head -1))"
}

install_ytdlp
install_ffmpeg
install_aria2

echo
echo "Desktop binaries ready in bin/:"
ls -lh bin/yt-dlp bin/ffmpeg bin/aria2c
echo "License texts are in bin/licenses/."
echo "Android bundles yt-dlp, ffmpeg and aria2c through the youtubedl-android Gradle dependencies."
