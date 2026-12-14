(* Condition (/;) attaches boolean guards directly to pattern clauses *)
comparePair[{x_, y_}] /; x == y := "equal";
comparePair[{x_, y_}] /; x > y := "greater";
comparePair[{x_, y_}] /; x < y := "less";

Print[comparePair[{3, 3}]]; (* "equal" *)
Print[comparePair[{5, 2}]]; (* "greater" *)
Print[comparePair[{1, 4}]]; (* "less" *)
