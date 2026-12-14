module LexicalScope (addBase, callWithLocalBase) where

base :: Int
base = 10

addBase :: Int -> Int
addBase x = x + base

callWithLocalBase :: Int
callWithLocalBase =
  let base = 100
   in seq base (addBase 5)

main :: IO ()
main = print callWithLocalBase
