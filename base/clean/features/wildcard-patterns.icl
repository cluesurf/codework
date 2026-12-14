module Main

import StdEnv

middle :: (a, b, c) -> b
middle (_, y, _) = y

Start :: String
Start = middle (1, "center", True)
