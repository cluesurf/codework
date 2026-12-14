(* A default DownValue supplies 0 automatically for any unseen key *)
countWords[words_List] := Module[{counts},
  counts[_] := 0;
  Do[counts[word] += 1, {word, words}];
  <|
    "apple" -> counts["apple"],
    "pear" -> counts["pear"],
    "banana" -> counts["banana"]
  |>
];

Print[countWords[{"apple", "pear", "apple"}]];
(* <|"apple" -> 2, "pear" -> 1, "banana" -> 0|> *)
