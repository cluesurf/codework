module Namespaces exposing (csvRow, tsvRow)

-- Each Elm module defines its own namespace qualifier:
--   module Csv exposing (format)   -> String.join ","
--   module Tsv exposing (format)   -> String.join "\t"

import Csv
import Tsv


csvRow : String
csvRow =
    Csv.format [ "a", "b" ]


tsvRow : String
tsvRow =
    Tsv.format [ "a", "b" ]
