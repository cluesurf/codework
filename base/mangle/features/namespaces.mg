Package main!

Use csv!
Use tsv!

Decl pair_row(A, B) bound [/string, /string].
pair_row("Ada", "Eng").

csv_line(Out) :- pair_row(A, B), csv.format(A, B, Out).
tsv_line(Out) :- pair_row(A, B), tsv.format(A, B, Out).
