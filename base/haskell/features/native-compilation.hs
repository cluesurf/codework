-- Compile to a standalone native binary:
-- ghc -O2 native-compilation.hs -o hello && ./hello
module Main (main) where

main :: IO ()
main = putStrLn "Hello, Ada!"
