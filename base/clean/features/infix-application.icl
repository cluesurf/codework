module Main

import StdEnv

divides infix 4 :: Int Int -> Bool
divides a b = b rem a == 0

Start :: Bool
Start = 3 divides 12
