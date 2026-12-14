-- greet-cli.cabal:
--   cabal-version: 3.0
--   name:          greet-cli
--   version:       0.1.0.0
--   executable greet-cli
--     main-is:       Main.hs
--     build-depends: base >= 4.18, liquidhaskell
--     ghc-options:   -O2 -fplugin=LiquidHaskell
-- Build with the standard Cabal toolchain:
--   cabal build exe:greet-cli && cabal run greet-cli
module Main (main) where

greet :: String -> String
greet name = "Hello, " ++ name ++ "!"

main :: IO ()
main = putStrLn (greet "Ada")
