(* Accumulate and FoldList compute inclusive prefix scans *)
prefixSums = Accumulate[{3, 1, 4, 1, 5}];
prefixProducts = FoldList[Times, {1, 2, 3, 4}];

Print[prefixSums];     (* {3, 4, 8, 9, 14} *)
Print[prefixProducts]; (* {1, 2, 6, 24} *)
