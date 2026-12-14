{-# LANGUAGE ForeignFunctionInterface #-}
-- Build a dynamic shared library exporting multiplyValues with C-ABI linkage:
--   ghc -shared -dynamic -fPIC dynamic-shared-library-export.hs -o libmath.so
module DynamicSharedLibraryExport (multiplyValues) where

import Data.Int (Int32)

foreign export ccall "multiplyValues"
  multiplyValues :: Int32 -> Int32 -> Int32

multiplyValues :: Int32 -> Int32 -> Int32
multiplyValues a b = a * b

main :: IO ()
main = print (multiplyValues 6 7)
