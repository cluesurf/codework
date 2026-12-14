module Main

import StdEnv

firstOrDefault :: [a] a -> a
firstOrDefault []      fallback = fallback
firstOrDefault [x:_]   _        = x

Start :: (Int, String)
Start = (firstOrDefault [10, 20] 0, firstOrDefault [] "none")
