chan results = [2] of { int };

proctype Multiply(int a; int b) {
  results ! (a * b);
}

init {
  int first, second;
  run Multiply(6, 7);
  run Multiply(3, 5);
  results ? first;
  results ? second;
  assert(first + second == 57);
}
