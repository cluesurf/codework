module Main

import StdEnv

computeFiveFactorial :: Int
computeFiveFactorial =
    let
        factorial :: Int -> Int
        factorial 0 = 1
        factorial n = n * factorial (n - 1)
    in
        factorial 5

Start :: Int
Start = computeFiveFactorial
