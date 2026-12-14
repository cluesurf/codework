I64 SumPowersOfTwo()
{
  I64 x, total = 0;
  for (x = 1; x < 100; x *= 2)
    total += x;
  return total;
}

"%d\n", SumPowersOfTwo;
