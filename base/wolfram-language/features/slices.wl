(* Span (start ;; stop) extracts a contiguous 1-based slice *)
items = {10, 20, 30, 40, 50};
middle = items[[2 ;; 4]];

Print[middle];        (* {20, 30, 40} *)
Print[Total[middle]]; (* 90 *)
