-- Compile this single source file to distinct target ecosystems:
--   futhark c multi-target-single-codebase.fut -o greet-native
--   futhark wasm --library multi-target-single-codebase.fut -o greet-wasm
--   futhark pyopencl --library multi-target-single-codebase.fut -o greet_gpu.py
entry greet [n] (name: [n]u8) : []u8 =
  "Hello, " ++ name ++ "!"

entry main : []u8 =
  greet "Ada"
