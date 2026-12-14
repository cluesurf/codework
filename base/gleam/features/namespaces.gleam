// Every Gleam module defines a qualified namespace (`src/csv.gleam`, `src/tsv.gleam`).
// Calling `csv.format` and `tsv.format` keeps identical names unambiguous.
import csv
import tsv

pub fn format_row() -> #(String, String) {
  let columns = ["a", "b"]
  #(csv.format(columns), tsv.format(columns))
}
