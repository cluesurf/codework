init {
  int sum = 0;
  int i;
  for (i : 1 .. 5) {
    sum = sum + (i * i)
  }
  assert(sum == 55)
}
