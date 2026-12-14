init {
  int i;
  int sum = 0;
  for (i : 1 .. 5) {
    sum = sum + (i * 2);
  }
  assert(sum == 30);
}
