-- Compile to portable STG bytecode and execute on GHC's bytecode interpreter:
--   ghc -fbyte-code -e main bytecode-virtual-machine.hs
--   runghc bytecode-virtual-machine.hs
module Main (main) where

main :: IO ()
main = putStrLn "Hello, Ada!"
