module NestedBlockComments (activeValue) where

activeValue :: Int
activeValue =
  {- outer comment around disabled computation
     {- inner comment around stale expression: 100 + 200 -}
     still inside outer comment
  -}
  42

main :: IO ()
main = print activeValue
