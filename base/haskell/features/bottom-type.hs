module BottomType (failWith, requirePositive) where

failWith :: String -> a
failWith = error

requirePositive :: Int -> Int
requirePositive n =
  if n > 0
    then n
    else failWith "expected positive integer"

main :: IO ()
main = print (requirePositive 8)
