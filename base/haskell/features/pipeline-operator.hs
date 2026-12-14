module PipelineOperator (normalizeName) where

import Data.Char (isSpace, toLower, toUpper)
import Data.Function ((&))

trim :: String -> String
trim = reverse . dropWhile isSpace . reverse . dropWhile isSpace

capitalize :: String -> String
capitalize [] = []
capitalize (first : rest) = toUpper first : map toLower rest

normalizeName :: String -> String
normalizeName raw =
  raw
    & trim
    & words
    & map capitalize
    & unwords

main :: IO ()
main = putStrLn (normalizeName " ada lovelace ")
