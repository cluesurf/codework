module Main (main) where

-- Compile directly to a standalone native binary via Phil LLVM / GHC AOT:
-- ghc -O2 -o hello native-compilation.hs
main :: IO ()
main = putStrLn "Hello, Ada!"
