(* Pattern matching and parallel list assignment unpack shapes directly *)
unpack[{Point[x_, y_], {name_, score_}}] := <|
  "x" -> x,
  "y" -> y,
  "name" -> name,
  "score" -> score
|>;

{personName, personScore} = {"Ada", 42};
Print[unpack[{Point[3, 4], {"Ada", 42}}]];
Print[{personName, personScore}];
