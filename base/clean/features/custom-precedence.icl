module Main

from StdEnv import class + (+), instance + Int, class * (*), instance * Int

(+++) infixl 7 :: Int Int -> Int
(+++) a b = a * b + 1

// '+' is infixl 6, so 1 + (2 +++ 3) = 1 + 7 = 8
Start :: Int
Start = 1 + 2 +++ 3
