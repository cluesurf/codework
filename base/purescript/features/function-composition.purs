module FunctionComposition (increment, square, squareAfterIncrement, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

increment :: Int -> Int
increment x = x + 1

square :: Int -> Int
square x = x * x

squareAfterIncrement :: Int -> Int
squareAfterIncrement = square <<< increment

main :: Effect Unit
main = logShow (squareAfterIncrement 4)
