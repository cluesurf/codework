(* Interfaces Csv.i3 and Tsv.i3 each export Format (READONLY cols: ARRAY OF TEXT): TEXT. *)
MODULE Main;

IMPORT Csv, Tsv;

CONST
  Columns = ARRAY [0..1] OF TEXT {"a", "b"};
VAR
  csvLine: TEXT;
  tsvLine: TEXT;
BEGIN
  csvLine := Csv.Format (Columns);
  tsvLine := Tsv.Format (Columns);
  EVAL csvLine;
  EVAL tsvLine;
END Main.
