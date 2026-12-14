-- Freeze resolved package versions and Hackage index-state into cabal.project.freeze:
--   cabal freeze
--   cabal build --offline
module LockfileReproducibleResolution (addVersioned) where

addVersioned :: Int -> Int -> Int
addVersioned a b = a + b

main :: IO ()
main = print (addVersioned 20 22)
