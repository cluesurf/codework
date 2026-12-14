module StringLiterals where

import Clash.Prelude
import qualified Prelude as P

greeting :: String
greeting = "Hello, \"world\"\n"

endsWithNewline :: Bool
endsWithNewline = P.last greeting == '\n'

charCount :: Int
charCount = P.length greeting
