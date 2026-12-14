module Main

import StdEnv

makeAdder :: Int -> (Int -> Int)
makeAdder step = \x -> x + step

Start :: Int
Start =
    let addFive = makeAdder 5
    in addFive 7
