module PointFreeDefinitions where

import Clash.Prelude
import qualified Prelude as P

square :: Int -> Int
square x = x * x

sumOfSquares :: [Int] -> Int
sumOfSquares = P.sum . P.map square

result :: Int
result = sumOfSquares [1, 2, 3, 4]
