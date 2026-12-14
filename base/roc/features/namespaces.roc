module [format_both]

import Csv
import Tsv

# Each imported module qualifies exports under its module namespace cleanly.
format_both : List Str -> (Str, Str)
format_both = |fields|
    (Csv.format(fields), Tsv.format(fields))

# Csv.format(["a", "b"]) -> "a,b"
# Tsv.format(["a", "b"]) -> "a\tb"
