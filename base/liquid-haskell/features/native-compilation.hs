-- Verify with Liquid Haskell and compile directly to native machine code:
--   ghc -O2 -fplugin=LiquidHaskell native-compilation.hs -o hello && ./hello
module Main (main) where

main :: IO ()
main = putStrLn "Hello, Ada!"
