inline positiveRatio(numerator, denominator, out) {
  assert(denominator > 0);
  out = numerator / denominator
}

init {
  int q;
  positiveRatio(20, 4, q);
  assert(q == 5)
}
