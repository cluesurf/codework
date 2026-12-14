module PureFunctions where

import Clash.Prelude

squareSum :: Int -> Int -> Int
squareSum a b = a * a + b * b

-- Performing IO inside `squareSum` is rejected statically:
-- Couldn't match expected type 'Int' with actual type 'IO ()'.
result :: Int
result = squareSum 3 4
