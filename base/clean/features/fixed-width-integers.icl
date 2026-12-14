module Main

import StdEnv

// Clean exposes exact byte widths via 8-bit Char and 64-bit machine Int
smallByte :: Char
smallByte = toChar 127

portInt :: Int
portInt = 65535

counter64 :: Int
counter64 = 1000000000000

Start :: (Int, Int, Int)
Start = (toInt smallByte, portInt, counter64)
