import csv
import tsv

def main() -> String & String:
  fields = ["a", "b"]
  # Module qualification keeps `csv.format` and `tsv.format` distinct.
  (csv.format(fields), tsv.format(fields))
