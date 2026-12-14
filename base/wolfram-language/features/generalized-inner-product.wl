(* Inner[combine, left, right, reduce] generalizes matrix multiplication *)
standardProduct = Inner[Times, {{1, 2}, {3, 4}}, {{5, 6}, {7, 8}}, Plus];
tropicalProduct = Inner[Plus, {{0, 3}, {2, 0}}, {{1, 4}, {5, 2}}, Min];

Print[standardProduct]; (* {{19, 22}, {43, 50}} *)
Print[tropicalProduct]; (* {{1, 4}, {3, 2}} *)
