inline divides(a, b, result) {
  result = ((b % a) == 0);
}

init {
  bool ok;
  divides(3, 12, ok);
  assert(ok);
  assert((12 % 3) == 0);
}
