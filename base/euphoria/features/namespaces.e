-- File csv.e declares `namespace csv` with `public function format(sequence row)`
-- File tsv.e declares `namespace tsv` with `public function format(sequence row)`
include csv.e as csv
include tsv.e as tsv

sequence row = {"Ada", "1843"}
puts(1, csv:format(row) & "\n")
puts(1, tsv:format(row) & "\n")
