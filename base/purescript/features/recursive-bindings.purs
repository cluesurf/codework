module RecursiveBindings (computeFactorial, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

computeFactorial :: Int -> Int
computeFactorial input =
  let
    factorial :: Int -> Int
    factorial n
      | n <= 1 = 1
      | otherwise = n * factorial (n - 1)
  in
    factorial input

main :: Effect Unit
main = do
  logShow (computeFactorial 5)
  logShow (computeFactorial 0)
