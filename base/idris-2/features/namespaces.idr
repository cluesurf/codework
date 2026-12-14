module Namespaces

import Data.List

namespace Csv
  export
  format : List String -> String
  format items = concat (intersperse "," items)

namespace Tsv
  export
  format : List String -> String
  format items = concat (intersperse "\t" items)

csvRow : String
csvRow = Csv.format ["a", "b"]

tsvRow : String
tsvRow = Tsv.format ["a", "b"]
