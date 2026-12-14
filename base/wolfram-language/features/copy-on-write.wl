(* Packed arrays share backing storage on assignment and clone lazily on mutation *)
original = Developer`ToPackedArray[{10, 20, 30}];
copy = original;

(* Wolfram lists are 1-based, so part 1 corresponds to index 0 *)
copy[[1]] = 99;

Print[original]; (* {10, 20, 30} *)
Print[copy];     (* {99, 20, 30} *)
