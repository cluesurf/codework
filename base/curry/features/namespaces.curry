-- Hierarchical modules provide qualified namespaces:
--   Format.Csv exports format :: [String] -> String
--   Format.Tsv exports format :: [String] -> String
module Namespaces (formatCsv, formatTsv) where

import qualified Format.Csv as Csv
import qualified Format.Tsv as Tsv

formatCsv :: [String] -> String
formatCsv = Csv.format

formatTsv :: [String] -> String
formatTsv = Tsv.format

main :: IO ()
main = do
  putStrLn (Csv.format ["a", "b"])
  putStrLn (Tsv.format ["a", "b"])
