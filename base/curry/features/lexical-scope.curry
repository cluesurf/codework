module LexicalScope (base, addBase, callWithShadow) where

base :: Int
base = 10

addBase :: Int -> Int
addBase x = x + base

callWithShadow :: Int
callWithShadow =
  let base = 100
  in addBase 5

main :: IO ()
main = print callWithShadow
