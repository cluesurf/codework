{-# LANGUAGE Safe #-}
module ZeroAmbientIOPurity (normalizeName) where

import Data.Char (isSpace, toLower)

-- Safe Haskell plus a pure type (String -> String, no IO) statically prevents
-- filesystem, clock, environment, or unsafePerformIO side effects.
normalizeName :: String -> String
normalizeName =
  map toLower . reverse . dropWhile isSpace . reverse . dropWhile isSpace

-- Performing IO inside a pure function is rejected at compile time:
-- invalid s = do _ <- readFile "/etc/hostname"; pure s

main :: IO ()
main = putStrLn (normalizeName " Ada ")
