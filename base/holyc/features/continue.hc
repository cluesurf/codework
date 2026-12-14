I64 SumPositive()
{
  I64 items[5] = {3, -1, 4, -2, 5};
  I64 i, total = 0;
  for (i = 0; i < 5; i++) {
    if (items[i] < 0)
      continue;
    total += items[i];
  }
  return total;
}

"%d\n", SumPositive;
