module Main (main) where

import Code (sieve)
import Data.Maybe (fromMaybe)
import System.Environment (getArgs)
import Text.Read (readMaybe)

main :: IO ()
main = do
  args <- getArgs
  let limit = case args of
        (s : _) -> max 0 (fromMaybe 1000000 (readMaybe s))
        [] -> 1000000
  (cnt, lastP, total) <- sieve limit
  putStrLn (show cnt ++ " " ++ show lastP ++ " " ++ show total)
