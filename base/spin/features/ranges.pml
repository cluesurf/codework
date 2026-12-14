init {
  int sum = 0;
  int k;
  for (k : 1 .. 5) {
    sum = sum + (k * 2)
  }
  assert(sum == 30)
}
