#!/bin/bash
# Builds llama.cpp (Metal) and the small C front in mac/llm as dylibs for the
# cleanup and rewrite model.
# Usage: build-llm.sh <llama.cpp source dir> <output dir>
# The output goes in Dictation.app/Contents/Frameworks/llm, a folder of its own:
# llama.cpp carries its own copy of ggml, so it must not share file names with
# the speech engine's ggml in Frameworks. Each dylib finds its neighbours via
# @loader_path.
set -euo pipefail
SRC=$1
OUT=$2
HERE=$(cd "$(dirname "$0")/.." && pwd)
BUILD=$(mktemp -d)

cmake -S "$SRC" -B "$BUILD" \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_OSX_ARCHITECTURES=arm64 \
  -DCMAKE_OSX_DEPLOYMENT_TARGET=13.3 \
  -DBUILD_SHARED_LIBS=ON \
  -DCMAKE_INSTALL_RPATH=@loader_path \
  -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON \
  -DLLAMA_BUILD_TESTS=OFF \
  -DLLAMA_BUILD_EXAMPLES=OFF \
  -DLLAMA_BUILD_SERVER=OFF \
  -DLLAMA_BUILD_TOOLS=OFF \
  -DLLAMA_CURL=OFF \
  -DGGML_METAL=ON \
  -DGGML_METAL_EMBED_LIBRARY=ON \
  -DGGML_NATIVE=OFF \
  -DGGML_OPENMP=OFF \
  -DGGML_BLAS=OFF
cmake --build "$BUILD" --target llama -j"$(sysctl -n hw.ncpu)"

mkdir -p "$OUT"
LLAMA=$(find "$BUILD" -name 'libllama.dylib' | head -n1)
test -n "$LLAMA"

# The front end, linked against libllama through @rpath.
clang -O2 -dynamiclib -arch arm64 -mmacosx-version-min=13.3 \
  -I "$SRC/include" -I "$SRC/ggml/include" \
  "$HERE/llm/dictllm.c" -L "$(dirname "$LLAMA")" -lllama \
  -install_name @rpath/libdictllm.dylib -Wl,-rpath,@loader_path \
  -o "$BUILD/libdictllm.dylib"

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
collect "$BUILD/libdictllm.dylib" libdictllm.dylib

# The speech engine's ggml is also called @rpath/libggml*.dylib, and dyld reuses
# a loaded library with the same install name. Give every library here its own
# name so the two copies of ggml never mix.
for f in "$OUT"/*.dylib; do
  name=$(basename "$f")
  case "$name" in libdictllm.dylib|llm-*) continue ;; esac
  mv "$f" "$OUT/llm-$name"
  install_name_tool -id "@rpath/llm-$name" "$OUT/llm-$name"
  for g in "$OUT"/*.dylib; do
    install_name_tool -change "@rpath/$name" "@rpath/llm-$name" "$g" 2>/dev/null || true
  done
done

for f in "$OUT"/*.dylib; do
  install_name_tool -add_rpath @loader_path "$f" 2>/dev/null || true
  if otool -L "$f" | tail -n +2 | awk '{print $1}' | grep -vE '^(@rpath/|/usr/lib/|/System/)'; then
    echo "::error::$f needs a library outside the app"; exit 1
  fi
done
# Nothing here may still point at a name the speech engine also uses.
if otool -L "$OUT"/*.dylib | grep -E '@rpath/lib(ggml|llama)' ; then
  echo "::error::a library still uses a shared install name"; exit 1
fi
ls -la "$OUT"
du -sh "$OUT"
