// Computes double the input integer value
inline doubleValue(n, out) {
  out = 2 * n // multiply n by 2
}

init {
  int res;
  doubleValue(21, res);
  assert(res == 42)
}
