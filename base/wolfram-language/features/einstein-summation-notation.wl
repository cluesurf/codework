(* TensorContract over TensorProduct contracts shared index slots (ij,jk->ik) *)
matrixA = {{1, 2}, {3, 4}};
matrixB = {{5, 6}, {7, 8}};

product = TensorContract[TensorProduct[matrixA, matrixB], {{2, 3}}];
trace = TensorContract[matrixA, {{1, 2}}];

Print[product]; (* {{19, 22}, {43, 50}} *)
Print[trace];   (* 5 *)
