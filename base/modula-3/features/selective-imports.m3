(* Assumes interface Stats exports Min, Max, and Abs. *)
MODULE SelectiveImports;

FROM Stats IMPORT Min, Max;

VAR
  smaller := Min (3, 7);
  larger := Max (3, 7);
BEGIN
  (* Calling Abs (-3) fails to compile because only Min and Max were imported. *)
  EVAL smaller;
  EVAL larger;
END SelectiveImports.
