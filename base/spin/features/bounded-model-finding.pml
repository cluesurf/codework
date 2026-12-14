typedef Row { bit next[4] }
Row edge[4];

init {
  byte i; byte j; byte k;
  for (i : 0 .. 3) {
    select (j : 0 .. 3);
    edge[i].next[j] = 1
  }
  for (k : 0 .. 3) { for (i : 0 .. 3) { for (j : 0 .. 3) {
    if :: edge[i].next[k] && edge[k].next[j] -> edge[i].next[j] = 1 :: else -> skip fi
  } } }
  // Spin finds a 4-node cyclic graph counterexample violating acyclicity
  assert(!(edge[0].next[0] || edge[1].next[1] || edge[2].next[2] || edge[3].next[3]))
}
