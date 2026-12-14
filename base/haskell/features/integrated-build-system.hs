-- greet-cli.cabal:
--   cabal-version: 3.0
--   name:          greet-cli
--   version:       0.1.0.0
--   executable greet-cli
--     main-is:       Main.hs
--     build-depends: base >= 4.18
--     ghc-options:   -Wall -O2
-- Build target using Cabal:
--   cabal build greet-cli
module Main (main) where

main :: IO ()
main = putStrLn "Hello from greet-cli!"
