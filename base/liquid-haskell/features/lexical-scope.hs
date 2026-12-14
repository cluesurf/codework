module LexicalScope (base, addBase, callWithShadowedBase) where

{-@ base :: { v:Int | v == 10 } @-}
base :: Int
base = 10

{-@ addBase :: x:Int -> { v:Int | v == x + 10 } @-}
addBase :: Int -> Int
addBase x = x + base

{-@ callWithShadowedBase :: { v:Int | v == 15 } @-}
callWithShadowedBase :: Int
callWithShadowedBase =
  let base = 100 :: Int
   in seq base (addBase 5)

main :: IO ()
main = print callWithShadowedBase
