module Normalize (normalizeName) where

import Data.Char (isSpace)

-- Without an IO return type, GHC forbids clock, filesystem, or environment access.
normalizeName :: String -> String
normalizeName = reverse . dropWhile isSpace . reverse . dropWhile isSpace
