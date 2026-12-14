module Normalize (normalizeName) where

import Clash.Prelude
import Data.Char (isSpace)
import qualified Prelude as P

trimLeft :: String -> String
trimLeft = P.dropWhile isSpace

normalizeName :: String -> String
normalizeName = P.reverse . trimLeft . P.reverse . trimLeft

-- Pure `String -> String` cannot read the clock, filesystem, or environment.
sample :: String
sample = normalizeName " Ada "
