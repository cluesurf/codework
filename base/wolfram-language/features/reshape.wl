(* ArrayReshape builds matrices with requested dimensions from a flat vector *)
flat = {1, 2, 3, 4, 5, 6};

Print[ArrayReshape[flat, {2, 3}]]; (* {{1, 2, 3}, {4, 5, 6}} *)
Print[ArrayReshape[flat, {3, 2}]]; (* {{1, 2}, {3, 4}, {5, 6}} *)
