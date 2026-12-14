-- hello-demo.cabal:
--   cabal-version: 3.0
--   name:          hello-demo
--   version:       0.1.0.0
--   executable hello-demo
--     main-is:       Main.hs
--     build-depends: base >= 4.18, liquidhaskell
--     ghc-options:   -fplugin=LiquidHaskell
-- Build and verify with Cabal:
--   cabal build && cabal run hello-demo
module Main (main) where

main :: IO ()
main = putStrLn "hello-demo ready"
