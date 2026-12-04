#!/usr/bin/env bash
# Full verification gate. Override with QUICK=1 to skip release builds.
set -euo pipefail

cd "$(dirname "$0")/.."

echo "== format =="
dart format --output=none --set-exit-if-changed .
echo "== analyze =="
flutter analyze
echo "== test =="
flutter test
echo "== codegen =="
dart run build_runner build

if [[ "${QUICK:-0}" != "1" ]]; then
  echo "== linux release =="
  flutter build linux --release
  echo "== android release (split ABI) =="
  flutter build apk --release --split-per-abi \
    --flavor full --target-platform android-arm64,android-x64
fi

echo "All checks passed."
