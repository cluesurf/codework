(* Set (=) returns the assigned value so it can run inside If conditions *)
countLongWords[words_List] := Module[{count = 0, wordLength},
  Do[
    If[(wordLength = StringLength[word]) > 3, count += 1],
    {word, words}
  ];
  count
];

Print[countLongWords[{"cat", "apple", "dog", "banana"}]]; (* 2 *)
Print[countLongWords[{"a", "to", "be"}]];                 (* 0 *)
