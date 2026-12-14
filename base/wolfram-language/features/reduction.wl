(* Total reduces along a selected level or across all matrix dimensions *)
matrix = {{1, 2, 3}, {4, 5, 6}};

rowSums = Total[matrix, {2}];
grandTotal = Total[matrix, 2];

Print[rowSums];    (* {6, 15} *)
Print[grandTotal]; (* 21 *)
