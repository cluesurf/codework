inline positiveRatio(numerator, denominator, quotient) {
  assert(denominator > 0);
  quotient = numerator / denominator;
}

init {
  int q;
  positiveRatio(20, 4, q);
  assert(q == 5);
}
