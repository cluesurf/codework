(* #1 and #2 bind positional pure-function arguments without parameter lists *)
pairs = {{"b", 2}, {"a", 1}, {"c", 3}};
sortedPairs = Sort[pairs, OrderedQ[{#1[[1]], #2[[1]]}] &];
shifted = (#1 + 5 &) /@ {10, 20, 30};
product = Fold[#1 * #2 &, 1, {2, 3, 4}];

Print[sortedPairs]; (* {{"a", 1}, {"b", 2}, {"c", 3}} *)
Print[shifted];     (* {15, 25, 35} *)
Print[product];     (* 24 *)
