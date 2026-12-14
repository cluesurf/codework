module Main

import StdEnv

pair :: (String, Int)
pair = ("Ada", 1843)

Start :: (String, Int)
Start = (fst pair, snd pair)
