(* Ordering returns the 1-based sorting permutation used to reorder parallel arrays *)
scores = {30, 10, 20};
names = {"C", "A", "B"};
order = Ordering[scores];

Print[order];          (* {2, 3, 1} *)
Print[scores[[order]]]; (* {10, 20, 30} *)
Print[names[[order]]];  (* {"A", "B", "C"} *)
