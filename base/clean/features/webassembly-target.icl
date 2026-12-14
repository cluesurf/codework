module WasmAdd

import StdEnv

// Compiled via Clean's ABC-to-WebAssembly toolchain (clm + abc2wasm)
add :: Int Int -> Int
add a b = a + b

Start :: Int
Start = add 20 22
