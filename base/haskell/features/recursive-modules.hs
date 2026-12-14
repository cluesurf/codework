-- Companion Odd.hs-boot declares:
--   module Odd (isOdd) where
--   isOdd :: Int -> Bool
-- Companion Odd.hs imports Even (isEven) and defines isOdd.
module Even (isEven) where

import {-# SOURCE #-} Odd (isOdd)

isEven :: Int -> Bool
isEven 0 = True
isEven n = isOdd (n - 1)

main :: IO ()
main = do
  print (isEven 4)
  print (isOdd 4)
  print (isOdd 7)
