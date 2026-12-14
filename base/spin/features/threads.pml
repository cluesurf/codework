int partial[2];

proctype SumSlice(byte slot; int a; int b; int c) {
  partial[slot] = a + b + c
}

init {
  run SumSlice(0, 1, 2, 3);
  run SumSlice(1, 4, 5, 6);
  (_nr_pr == 1);
  assert(partial[0] + partial[1] == 21)
}
