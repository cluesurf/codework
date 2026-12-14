module Currying (multiply, double, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

multiply :: Int -> Int -> Int
multiply a b = a * b

double :: Int -> Int
double = multiply 2

main :: Effect Unit
main = logShow (double 9)
