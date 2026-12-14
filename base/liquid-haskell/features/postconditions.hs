module Postconditions (absVal) where

{-@ absVal :: x:Int -> { v:Int | v >= 0 && (v == x || v == 0 - x) } @-}
absVal :: Int -> Int
absVal x
  | x >= 0    = x
  | otherwise = 0 - x

main :: IO ()
main = do
  print (absVal (-7))
  print (absVal 4)
