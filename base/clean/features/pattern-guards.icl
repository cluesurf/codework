module Main

import StdEnv

comparePair :: (Int, Int) -> String
comparePair (x, y)
    | x == y    = "equal"
    | x > y     = "greater"
    | otherwise = "less"

Start :: [String]
Start = map comparePair [(3, 3), (5, 2), (1, 4)]
