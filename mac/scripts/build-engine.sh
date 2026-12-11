#!/bin/bash
# Builds the CrispASR speech engine for Apple silicon, with Metal, as dylibs.
# Usage: build-engine.sh <crispasr source dir> <output dir>
# The output dir gets libcrispasr.dylib and every dylib it needs, each with
# @loader_path as its search path, ready to drop into Dictation.app/Contents/Frameworks.
set -euo pipefail
SRC=$1
OUT=$2
BUILD=$(mktemp -d)

cmake -S "$SRC" -B "$BUILD" \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_OSX_ARCHITECTURES=arm64 \
  -DCMAKE_OSX_DEPLOYMENT_TARGET=13.3 \
  -DBUILD_SHARED_LIBS=ON \
  -DCMAKE_INSTALL_RPATH=@loader_path \
  -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON \
  -DCRISPASR_BUILD_TESTS=OFF \
  -DCRISPASR_BUILD_SERVER=OFF \
  -DCRISPASR_BUILD_EXAMPLES=OFF \
  -DCRISPASR_CURL=OFF \
  -DGGML_METAL=ON \
  -DGGML_METAL_EMBED_LIBRARY=ON \
  -DGGML_NATIVE=OFF \
  -DGGML_OPENMP=OFF
cmake --build "$BUILD" --target crispasr-lib -j"$(sysctl -n hw.ncpu)"

ENTRY=$(find "$BUILD" -name 'libcrispasr.dylib' | head -n1)
test -n "$ENTRY"
mkdir -p "$OUT"

# Copy a dylib under the given name, then everything it loads through @rpath.
collect() {
  local src=$1 name=$2
  [ -f "$OUT/$name" ] && return 0
  cp -L "$src" "$OUT/$name"
  chmod u+w "$OUT/$name"
  local dep depname depsrc
  for dep in $(otool -L "$OUT/$name" | tail -n +2 | awk '{print $1}' | grep '^@rpath/' || true); do
    depname=${dep#@rpath/}
    depsrc=$(find "$BUILD" -name "$depname" \( -type f -o -type l \) | head -n1)
    if [ -z "$depsrc" ]; then echo "::error::Can't find $depname, needed by $name"; exit 1; fi
    collect "$depsrc" "$depname"
  done
}
collect "$ENTRY" libcrispasr.dylib

# Every library must find its neighbours through @loader_path, and must need
# nothing outside the app except macOS's own libraries.
for f in "$OUT"/*.dylib; do
  if ! otool -l "$f" | grep -A2 LC_RPATH | grep -q '@loader_path'; then
    install_name_tool -add_rpath @loader_path "$f"
  fi
  bad=$(otool -L "$f" | tail -n +2 | awk '{print $1}' | grep -v -E '^(@rpath/|/usr/lib/|/System/Library/)' || true)
  if [ -n "$bad" ]; then
    echo "::error::$(basename "$f") needs libraries a Mac won't have: $bad"
    exit 1
  fi
done
echo "Engine libraries:"
ls -la "$OUT"
