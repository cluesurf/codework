module Main

import StdEnv

addSelf :: Int -> Int
addSelf lazyValue = lazyValue + lazyValue

ignoreFirst :: Int Int -> Int
ignoreFirst _ fallback = fallback

// Shared graph nodes evaluate at most once; unused args are never forced
computeScore :: Int
computeScore = 21

Start :: (Int, Int)
Start = (ignoreFirst (abort "unused") 0, addSelf computeScore)
