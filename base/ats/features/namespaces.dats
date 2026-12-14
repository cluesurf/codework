#include "share/atspre_staload.hats"

// Each qualified staload creates an isolated namespace prefix ($Csv, $Tsv):
//   csv.sats: fun format (items: List0 (string)): string
//   tsv.sats: fun format (items: List0 (string)): string
staload Csv = "csv.sats"
staload Tsv = "tsv.sats"

implement main0 () = let
  val fields = $list{string} ("a", "b")
  val csv_line = $Csv.format (fields)
  val tsv_line = $Tsv.format (fields)
  val () = assertloc (csv_line = "a,b")
  val () = assertloc (tsv_line = "a\tb")
in
  println! (csv_line, " | ", tsv_line)
end
