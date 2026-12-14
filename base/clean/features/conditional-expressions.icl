module Main

import StdEnv

classifyTemp :: Int -> String
classifyTemp temp = tier
where
    tier = if (temp >= 30) "hot" (if (temp >= 15) "mild" "cold")

Start :: [String]
Start = [classifyTemp 35, classifyTemp 20, classifyTemp 5]
