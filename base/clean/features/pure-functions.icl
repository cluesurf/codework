module Main

import StdEnv

// Without a *World parameter, console I/O and global mutation are impossible
squareSum :: Int Int -> Int
squareSum a b = a * a + b * b

Start :: Int
Start = squareSum 3 4
