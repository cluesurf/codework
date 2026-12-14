/ Run with worker threads (`k -s 4 parallel-loops.k`).
/ Monadic `':` (parallel each) asserts independent element evaluations.
parallelSquare:{[xs] {x*x}':xs}

parallelSquare 1 2 3 4 5 6   / 1 4 9 16 25 36
parallelSquare 0#0           / 0#0
