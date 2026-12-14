module Main

import StdEnv

// '!' forces accumulator eagerly at every recursive step
strictSum :: !Int ![Int] -> Int
strictSum acc []     = acc
strictSum acc [x:xs] = strictSum (acc + x) xs

Start :: Int
Start = strictSum 0 [1, 2, 3, 4, 5]
