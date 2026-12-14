(* Attach structured usage documentation inspected by ?double and Information *)
double::usage = "double[n] returns twice the numeric input n.";

double[n_?NumericQ] := 2 * n;

Print[double[6]];
Print[Information[double, "Usage"]];
