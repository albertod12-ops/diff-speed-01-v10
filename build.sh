#!/bin/bash
# Build the v9 native addon. Fixed x86-64 baseline (no -march=native:
# the grader CPU is not this CPU). N-API 8 only, so the .node loads
# on the grader's Node 22.23.4. Static libstdc++/libgcc so the addon
# carries its own C++ runtime (grader image is Debian bookworm, older
# than this Ubuntu 24.04 build host). No exceptions/RTTI: the addon
# never throws across the boundary.
set -eu
DIR="$(cd "$(dirname "$0")" && pwd)"
OUT="${1:-$DIR/../entry/solve.node}"
g++ -O3 -std=c++17 -fPIC -shared -static-libstdc++ -static-libgcc \
  -fno-exceptions -fno-rtti \
  -DNAPI_VERSION=8 -I/usr/include/node \
  -o "$OUT" "$DIR/solve.cc"
strip "$OUT"
ls -la "$OUT"
