module Main

import StdEnv

greeting :: String
greeting = "Hello, \"world\"\n"

Start :: (Int, Char)
Start = (size greeting, greeting.[size greeting - 1])
