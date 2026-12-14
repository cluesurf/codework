-- Compile to a portable WebAssembly library (.wasm + ES module wrapper):
--   futhark wasm --library webassembly-target.fut -o adder
-- Exported `add(20, 22)` returns 42.
entry add (a: i32) (b: i32) : i32 =
  a + b

entry main : i32 =
  add 20 22
