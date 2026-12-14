(* Return inside Do exits the loop and yields the carried value directly *)
firstDoubledOverTen[numbers_List] :=
  Do[
    If[item > 10, Return[item * 2]],
    {item, numbers}
  ];

Print[firstDoubledOverTen[{3, 7, 12, 19}]]; (* 24 *)
Print[firstDoubledOverTen[{1, 2, 11}]];     (* 22 *)
