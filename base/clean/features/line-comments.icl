module Main

import StdEnv

// Doubles the supplied integer value
doubleValue :: Int -> Int
doubleValue n = 2 * n // multiply input by 2

Start :: Int
Start = doubleValue 21
