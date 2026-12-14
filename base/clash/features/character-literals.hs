module CharacterLiterals where

import Clash.Prelude
import Data.Char (ord)

letter :: Char
letter = 'A'

omega :: Char
omega = 'Ω'

codePoints :: (Int, Int)
codePoints = (ord letter, ord omega)
