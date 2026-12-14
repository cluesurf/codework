module Main

import StdEnv

Start :: [Int]
Start = [x * x \\ x <- [1..10] | x rem 2 == 0]
