module LayoutInsertion (rectArea) where

rectArea :: Int
rectArea =
  let width  = 4
      height = 5
  in width * height

main :: IO ()
main = print rectArea
