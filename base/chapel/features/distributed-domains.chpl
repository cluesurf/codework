use BlockDist;

const D = blockDist.createDomain({1..16});
var A: [D] int;

forall i in D {
  assert(A[i].locale == here);
  A[i] = i * 2;
}

assert(A[1] == 2 && A[4] == 8);
writeln(A[1..4]);
