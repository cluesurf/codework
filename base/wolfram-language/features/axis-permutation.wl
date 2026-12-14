(* Transpose reorders tensor axes using a 1-based target level permutation *)
cube = ArrayReshape[Range[12], {2, 3, 2}];
permuted = Transpose[cube, {2, 1, 3}];

Print[Dimensions[permuted]];                      (* {3, 2, 2} *)
Print[Transpose[{{1, 2, 3}, {4, 5, 6}}, {2, 1}]]; (* {{1, 4}, {2, 5}, {3, 6}} *)
