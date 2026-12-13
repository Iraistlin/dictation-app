#!/bin/bash
# Builds the phone's text model helper: llama.cpp (CPU, static) plus
# llm-cli/dictllm_cli.c, as one arm64 program named libdictllm.so so Android
# installs it next to the speech engine.
# Usage: build-android.sh <llama.cpp source dir> <NDK dir> <output file>
set -euo pipefail
SRC=$1
NDK=$2
OUT=$3
HERE=$(cd "$(dirname "$0")/.." && pwd)
BUILD=$(mktemp -d)

cmake -S "$SRC" -B "$BUILD" \
  -DCMAKE_TOOLCHAIN_FILE="$NDK/build/cmake/android.toolchain.cmake" \
  -DANDROID_ABI=arm64-v8a \
  -DANDROID_PLATFORM=android-30 \
  -DANDROID_STL=c++_static \
  -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_SHARED_LIBS=OFF \
  -DLLAMA_BUILD_TESTS=OFF \
  -DLLAMA_BUILD_EXAMPLES=OFF \
  -DLLAMA_BUILD_SERVER=OFF \
  -DLLAMA_BUILD_TOOLS=OFF \
  -DLLAMA_CURL=OFF \
  -DGGML_OPENMP=OFF \
  -DGGML_NATIVE=OFF \
  -DGGML_CPU_ARM_ARCH=armv8.2-a+dotprod+i8mm+fp16
cmake --build "$BUILD" --target llama -j"$(nproc)"

BIN="$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin"
LIBS=$(find "$BUILD" \( -name 'libllama.a' -o -name 'libggml*.a' \) | sort)
echo "Linking: $LIBS"
"$BIN/aarch64-linux-android30-clang" -O2 -std=gnu11 -c -I "$SRC/include" -I "$SRC/ggml/include" -I "$HERE/mac/llm" \
  "$HERE/llm-cli/dictllm_cli.c" -o "$BUILD/dictllm_cli.o"
# The ggml archives refer to each other, so group them for the linker.
"$BIN/aarch64-linux-android30-clang++" -static-libstdc++ -o "$BUILD/dictllm" "$BUILD/dictllm_cli.o" \
  -Wl,--start-group $LIBS -Wl,--end-group -llog -lm -ldl
mkdir -p "$(dirname "$OUT")"
"$BIN/llvm-strip" -o "$OUT" "$BUILD/dictllm"
ls -la "$OUT"
