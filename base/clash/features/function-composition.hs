module FunctionComposition where

import Clash.Prelude

increment :: Int -> Int
increment x = x + 1

square :: Int -> Int
square x = x * x

incThenSquare :: Int -> Int
incThenSquare = square . increment

result :: Int
result = incThenSquare 4
