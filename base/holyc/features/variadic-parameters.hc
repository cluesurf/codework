I64 SumAll(...)
{
  I64 i, total = 0;
  for (i = 0; i < argc; i++)
    total += argv[i];
  return total;
}

"%d\n", SumAll(1, 2, 3, 4);
