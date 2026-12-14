-- Module Csv defines: format :: [String] -> String
-- Module Tsv defines: format :: [String] -> String
module Main where

import Clash.Prelude
import qualified Csv
import qualified Tsv

main :: IO ()
main = do
  putStrLn (Csv.format ["ada", "42"])
  putStrLn (Tsv.format ["ada", "42"])
