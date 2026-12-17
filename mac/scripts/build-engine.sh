#!/bin/bash
# Builds the CrispASR speech engine for Apple silicon, with Metal, as dylibs.
# Usage: build-engine.sh <crispasr source dir> <output dir>
# The output dir gets libcrispasr.dylib and every dylib it needs, each with
# @loader_path as its search path, ready to drop into Dictation.app/Contents/Frameworks,
# and the engine's graphics code, compiled ahead of time (default.metallib, plus
# ggml-tensor.metallib for the newest chips), for Contents/Resources.
#
# Compiled ahead of time, macOS maps the graphics code from the file instead of
# compiling all 37 kernel libraries into Nook's own memory on the first
# dictation, where they stayed (about 27 MB) until Nook quit.
# metal-src/ holds the kernel sources, only so the build can measure the old way.
set -euo pipefail
SRC=$1
OUT=$2
BUILD=$(mktemp -d)

# Xcode 26 ships the Metal compiler as a separate download.
if ! xcrun -sdk macosx metal --version >/dev/null 2>&1; then
  xcodebuild -downloadComponent MetalToolchain || sudo xcodebuild -downloadComponent MetalToolchain
fi
xcrun -sdk macosx metal --version

# ggml passes both -mmacosx-version-min and -mtargetos=macos26.0 to the tensor
# kernels (newest chips only, macOS 26), which the Metal compiler refuses. Those
# kernels only ever run on macOS 26, so they drop the macOS 13 minimum.
CM="$SRC/ggml/src/ggml-metal/CMakeLists.txt"
if ! grep -q XC_FLAGS_TENSOR_BASE "$CM"; then
  perl -0pi -e 's/set\(XC_FLAGS_TENSOR \$\{XC_FLAGS\} /set(XC_FLAGS_TENSOR_BASE \${XC_FLAGS})\n        list(FILTER XC_FLAGS_TENSOR_BASE EXCLUDE REGEX "^-mmacosx-version-min")\n        set(XC_FLAGS_TENSOR \${XC_FLAGS_TENSOR_BASE} /' "$CM"
fi
grep -n "XC_FLAGS_TENSOR" "$CM"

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
  -DGGML_METAL_EMBED_LIBRARY=OFF \
  -DGGML_METAL_MACOSX_VERSION_MIN=13.3 \
  -DGGML_NATIVE=OFF \
  -DGGML_OPENMP=OFF
cmake --build "$BUILD" --target crispasr-lib ggml-metal-lib -j"$(sysctl -n hw.ncpu)"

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
# The precompiled graphics code.
test -s "$BUILD/bin/default.metallib"
cp "$BUILD/bin/default.metallib" "$OUT/"
if [ -s "$BUILD/bin/ggml-tensor.metallib" ]; then cp "$BUILD/bin/ggml-tensor.metallib" "$OUT/"; fi
# Kernel sources for the build's before-and-after measurement (never shipped).
M="$SRC/ggml/src/ggml-metal"
mkdir -p "$OUT/metal-src/kernels"
cp "$M"/kernels/*.metal "$M"/kernels/*.h "$OUT/metal-src/kernels/"
cp "$M/ggml-metal-impl.h" "$SRC/ggml/src/ggml-common.h" "$OUT/metal-src/"
echo "Engine libraries:"
ls -la "$OUT"
