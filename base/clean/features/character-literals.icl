module Main

import StdEnv

letter :: Char
letter = 'A'

omegaCodePoint :: Int
omegaCodePoint = 0x03A9 // Unicode scalar value for 'Ω'

Start :: (Char, Int, Int)
Start = (letter, toInt letter, omegaCodePoint)
