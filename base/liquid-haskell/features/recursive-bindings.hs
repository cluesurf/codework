module RecursiveBindings (factorial) where

{-@ factorial :: n:Nat -> { v:Nat | v >= 1 } / [n] @-}
factorial :: Int -> Int
factorial n =
  let {-@ go :: k:Nat -> { v:Nat | v >= 1 } / [k] @-}
      go :: Int -> Int
      go 0 = 1
      go k = k * go (k - 1)
   in go n

main :: IO ()
main = do
  print (factorial 5)
  print (factorial 0)
