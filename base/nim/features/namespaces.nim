# csv.nim exports `proc format*(items: openArray[string]): string`
# tsv.nim exports `proc format*(items: openArray[string]): string`
from csv import nil
from tsv import nil

proc main() =
  echo csv.format(["a", "b"])
  echo tsv.format(["a", "b"])

main()
