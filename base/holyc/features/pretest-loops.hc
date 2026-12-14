I64 Halvings(I64 n)
{
  I64 steps = 0;
  while (n > 1) {
    n /= 2;
    steps++;
  }
  return steps;
}

"%d %d\n", Halvings(1), Halvings(16);
