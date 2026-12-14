-- Compile directly to native machine code: ghc -O2 Main.hs -o hello
module Main where

main :: IO ()
main = putStrLn "Hello, Ada!"
