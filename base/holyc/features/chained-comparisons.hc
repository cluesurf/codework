Bool InRange(I64 score)
{
  return 0 < score <= 100;
}

"%d %d %d\n", InRange(0), InRange(50), InRange(100);
