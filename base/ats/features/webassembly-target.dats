// Compile ATS2 to portable C via patsopt, then target WebAssembly with Emscripten:
//   patsopt -o add_dats.c -d webassembly-target.dats
//   emcc -O2 -sSTANDALONE_WASM -sEXPORTED_FUNCTIONS='["_add"]' \
//     -I"$PATSHOME" -I"$PATSHOME/ccomp/runtime" add_dats.c -o add.wasm
#define ATS_DYNLOADFLAG 0

staload "prelude/SATS/integer_fixed.sats"

extern fun add (left: int32, right: int32): int32 = "ext#add"

implement add (left, right) = left + right
