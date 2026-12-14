/ Start K4 with worker threads (`k -s 2 threads.k`).
/ Monadic `':` (parallel each) runs disjoint tasks on OS threads and joins.
threadedSum:{[left;right]
  partials:(+/)':(left;right)
  +/partials}

threadedSum[1 2 3; 4 5 6]   / 21
