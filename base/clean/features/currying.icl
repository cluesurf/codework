module Main

import StdEnv

multiply :: Int -> (Int -> Int)
multiply a = \b -> a * b

double :: Int -> Int
double = multiply 2

Start :: Int
Start = double 9
