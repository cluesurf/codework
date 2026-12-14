module Main

import StdEnv

base :: Int
base = 10

addBase :: Int -> Int
addBase x = x + base

caller :: Int
caller = let base = 100 in addBase 5

Start :: Int
Start = caller
