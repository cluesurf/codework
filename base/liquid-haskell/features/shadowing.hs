module Shadowing (shadowedResult) where

shadowedResult :: Int
shadowedResult =
  let value = "42"
   in let value = read value :: Int
       in let value = value * 2
           in value

main :: IO ()
main = print shadowedResult
