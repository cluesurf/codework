(* Pick filters elements in one pass wherever the mask equals 1 *)
compress[mask_List, values_List] := Pick[values, mask, 1];

Print[compress[{1, 0, 1, 0, 1}, {10, 20, 30, 40, 50}]]; (* {10, 30, 50} *)
Print[compress[{0, 0, 0}, {1, 2, 3}]];                 (* {} *)
