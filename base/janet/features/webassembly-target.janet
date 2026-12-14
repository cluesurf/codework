# Workaround: emit C via `spork/cjanet` (or embed `janet.c` with Emscripten)
# and compile to WebAssembly exporting `add(a, b)`:
#   janet add.janet > add.c
#   emcc -O2 add.c -s STANDALONE_WASM=1 -s EXPORTED_FUNCTIONS=_add --no-entry -o add.wasm
(use spork/cjanet)

(function add [a:int b:int] -> int
  (return (+ a b)))
