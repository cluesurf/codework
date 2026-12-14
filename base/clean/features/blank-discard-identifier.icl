module Main

import StdEnv

secondValue :: (a, b) -> b
secondValue (_, second) = second

Start :: String
Start = secondValue (101, "ok")
