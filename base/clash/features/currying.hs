module Currying where

import Clash.Prelude

multiply :: Int -> Int -> Int
multiply a b = a * b

double :: Int -> Int
double = multiply 2

result :: Int
result = double 9
