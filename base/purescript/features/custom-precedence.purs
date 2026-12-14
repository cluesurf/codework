module CustomPrecedence (mulAdd, (+++), resultA, resultB, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

mulAdd :: Int -> Int -> Int
mulAdd a b = a * b + 1

-- (+) in Prelude has precedence 6, so precedence 7 binds (+++) tighter.
infixl 7 mulAdd as +++

resultA :: Int
resultA = 1 + 2 +++ 3

resultB :: Int
resultB = 2 +++ 3 + 1

main :: Effect Unit
main = do
  logShow resultA
  logShow resultB
