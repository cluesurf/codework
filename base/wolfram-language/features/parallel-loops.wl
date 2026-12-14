(* ParallelTable distributes independent iterations across worker kernels *)
parallelSquare[values_List] := ParallelTable[item^2, {item, values}];

Print[parallelSquare[{1, 2, 3, 4, 5, 6}]]; (* {1, 4, 9, 16, 25, 36} *)
Print[parallelSquare[{}]];                 (* {} *)
