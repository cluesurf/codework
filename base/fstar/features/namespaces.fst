module Main

module Csv = Format.Csv
module Tsv = Format.Tsv

// `Format.Csv` exports `format` joining columns with ","
// and `Format.Tsv` exports `format` joining columns with "\t".
let csv_row : string = Csv.format ["a"; "b"]
let tsv_row : string = Tsv.format ["a"; "b"]
