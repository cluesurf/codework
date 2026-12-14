module Main

import StdEnv

:: Result e a = Ok a | Err e

parsePort :: String -> Result String Int
parsePort text
    | size text == 0 || not (and [isDigit c \\ c <-: text]) = Err "not a number"
    # port = toInt text
    | port >= 1 && port <= 65535 = Ok port
    = Err "port out of range"

Start :: [Result String Int]
Start = [parsePort "8080", parsePort "0", parsePort "abc"]
