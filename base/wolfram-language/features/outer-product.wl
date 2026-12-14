(* Outer applies a binary operator to every cross pair of two lists *)
multiplicationTable = Outer[Times, {1, 2, 3}, {10, 20, 30}];
additionTable = Outer[Plus, {1, 2}, {10, 20}];

Print[multiplicationTable]; (* {{10, 20, 30}, {20, 40, 60}, {30, 60, 90}} *)
Print[additionTable];       (* {{11, 21}, {12, 22}} *)
