module NestedBlockComments (activeValue) where

{-@ activeValue :: { v:Int | v == 42 } @-}
activeValue :: Int
activeValue =
  {- Outer block comment disabling legacy logic:
     {- Inner nested block comment: 100 + 200 -}
     still inside the outer comment -}
  42

main :: IO ()
main = print activeValue
