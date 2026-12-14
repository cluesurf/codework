(* Functions are ordinary expressions stored and iterated in lists *)
addOne[x_] := x + 1;
square[x_] := x * x;

applyAll[operations_List, initial_] := Fold[#2[#1] &, initial, operations];

Print[applyAll[{addOne, square}, 3]]; (* 16 *)
