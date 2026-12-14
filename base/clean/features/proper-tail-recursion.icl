module Main

import StdEnv

sumTo :: !Int !Int -> Int
sumTo 0 acc = acc
sumTo n acc = sumTo (n - 1) (acc + n)

Start :: Int
Start = sumTo 100000 0
