module BottomType (failWith, requirePositive) where

-- error :: String -> a inhabits the polymorphic bottom type matching any return type.
failWith :: String -> a
failWith = error

requirePositive :: Int -> Int
requirePositive n =
  if n > 0
    then n
    else failWith "expected a positive integer"

main :: IO ()
main = print (requirePositive 8)
