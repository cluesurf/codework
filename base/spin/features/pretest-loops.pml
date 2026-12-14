inline halvings(n, count) {
  int cur = n;
  count = 0;
  do
  :: cur > 1 -> cur = cur / 2; count++
  :: else -> break
  od
}

init {
  int c0; int c8;
  halvings(1, c0);
  halvings(8, c8);
  assert(c0 == 0 && c8 == 3)
}
