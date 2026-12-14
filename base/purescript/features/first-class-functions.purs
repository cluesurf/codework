module FirstClassFunctions (addOne, square, applyAll, main) where

import Prelude

import Data.Foldable (foldl)
import Effect (Effect)
import Effect.Console (logShow)

addOne :: Int -> Int
addOne x = x + 1

square :: Int -> Int
square x = x * x

applyAll :: forall a. Array (a -> a) -> a -> a
applyAll operations initial = foldl (\acc fn -> fn acc) initial operations

main :: Effect Unit
main = logShow (applyAll [ addOne, square ] 3)
