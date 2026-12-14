module FirstClassFunctions where

import Clash.Prelude
import qualified Prelude as P

addOne :: Int -> Int
addOne x = x + 1

square :: Int -> Int
square x = x * x

pipeline :: [Int -> Int]
pipeline = [addOne, square]

result :: Int
result = P.foldl (\acc fn -> fn acc) 3 pipeline
