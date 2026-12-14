module LexicalScope (base, addBase, callFromShadowedScope) where

base :: Int
base = 10

addBase :: Int -> Int
addBase x = x + base

callFromShadowedScope :: Int
callFromShadowedScope =
  let base = 100
   in seq base (addBase 5)
