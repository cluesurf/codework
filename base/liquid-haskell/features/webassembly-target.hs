{-# LANGUAGE ForeignFunctionInterface #-}
-- Compile to WebAssembly with the GHC wasm backend:
--   wasm32-wasi-ghc -no-hs-main -optl-Wl,--export=add webassembly-target.hs -o add.wasm
module WebAssemblyTarget (add) where

import Foreign.C.Types (CInt (..))

foreign export ccall add :: CInt -> CInt -> CInt

add :: CInt -> CInt -> CInt
add a b = a + b
