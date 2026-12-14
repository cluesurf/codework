byte next[4];

init {
  byte i, cur, steps;
  for (i : 0 .. 3) {
    select(next[i] : 0 .. 3);
  }
  cur = next[0];
  for (steps : 1 .. 4) {
    assert(cur != 0); // SPIN finds a concrete 4-node cycle counterexample
    cur = next[cur];
  }
}
