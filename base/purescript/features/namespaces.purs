-- Module Csv (format) defines: format = joinWith ","
-- Module Tsv (format) defines: format = joinWith "\t"
module Namespaces (main) where

import Prelude

import Csv as Csv
import Effect (Effect)
import Effect.Console (log)
import Tsv as Tsv

main :: Effect Unit
main = do
  let row = [ "a", "b" ]
  log (Csv.format row)
  log (Tsv.format row)
