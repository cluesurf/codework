module Main

import StdEnv

applyTwice :: (a -> a) a -> a
applyTwice fn value = fn (fn value)

Start :: Int
Start = applyTwice (\x -> x + 3) 4
