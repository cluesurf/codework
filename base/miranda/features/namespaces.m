|| Separate modules export colliding names cleanly via %include aliasing
%include "csv" csv_format/format
%include "tsv" tsv_format/format

row :: [[char]]
row = ["Ada", "1843"]

main :: ([char], [char])
main = (csv_format row, tsv_format row)
