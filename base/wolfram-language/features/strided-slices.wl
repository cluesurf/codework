(* Three-part Span (start ;; stop ;; step) selects strided elements *)
everySecond[numbers_List] := numbers[[2 ;; 7 ;; 2]];

Print[everySecond[{0, 1, 2, 3, 4, 5, 6, 7}]]; (* {1, 3, 5} *)
