(* Threaded broadcasts a 1D row vector across every row of a matrix *)
matrix = {{1, 2}, {3, 4}};
bias = {10, 20};
result = matrix + Threaded[bias];

Print[result]; (* {{11, 22}, {13, 24}} *)
