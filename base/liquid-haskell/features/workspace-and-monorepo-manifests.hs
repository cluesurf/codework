-- cabal.project:
--   packages:
--     packages/math-lib/math-lib.cabal
--     packages/app-bin/app-bin.cabal
-- Build both workspace packages under one shared cabal.project.freeze lockfile:
--   cabal build all && cabal run app-bin
module WorkspaceAndMonorepoManifests (add) where

{-@ add :: a:Int -> b:Int -> { v:Int | v == a + b } @-}
add :: Int -> Int -> Int
add a b = a + b

main :: IO ()
main = print (add 2 3)
