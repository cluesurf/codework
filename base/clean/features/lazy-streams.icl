module Main

import StdEnv

naturals :: [Int]
naturals = [1..]

Start :: [Int]
Start = take 4 (filter (\x -> x rem 2 == 0) naturals)
