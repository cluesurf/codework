module NestedBlockComments (activeValue) where

activeValue :: Int
activeValue =
  {- outer block comment wrapping an inner comment:
     {- disabled expression: 1 + "ignored" -}
     outer comment continues until matching closing brace -}
  42

main :: IO ()
main = print activeValue
