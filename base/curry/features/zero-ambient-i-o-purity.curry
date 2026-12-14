module ZeroAmbientIOPurity (normalizeName) where

import Data.Char (isSpace, toLower)

-- A pure signature (String -> String, with no IO type) statically prevents
-- reading the clock, filesystem, or environment inside this module.
normalizeName :: String -> String
normalizeName =
  map toLower . reverse . dropWhile isSpace . reverse . dropWhile isSpace

-- Calling readFile or getClockTime inside normalizeName fails type checking:
-- invalid s = do _ <- readFile "/etc/hostname"; return s

main :: IO ()
main = putStrLn (normalizeName " Ada ")
