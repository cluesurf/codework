module CustomPrecedence where

import Clash.Prelude

infixl 7 +++

(+++) :: Int -> Int -> Int
a +++ b = a * b + 1

-- Evaluates as 1 + (2 +++ 3) = 1 + 7 = 8
result :: Int
result = 1 + 2 +++ 3
