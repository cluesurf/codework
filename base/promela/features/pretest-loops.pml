inline halvings(input, steps) {
  int n = input;
  steps = 0;
  do
  :: n > 1 -> n = n / 2; steps++
  :: else -> break
  od;
}

init {
  int c0, c3;
  halvings(1, c0);
  halvings(8, c3);
  assert(c0 == 0 && c3 == 3);
}
