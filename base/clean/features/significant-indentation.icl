module Main

import StdEnv

classifySign :: Int -> String
classifySign n
    | n > 0     = "positive"
    | n == 0    = "zero"
    | otherwise = "negative"

Start :: [String]
Start = [classifySign 5, classifySign 0, classifySign -3]
