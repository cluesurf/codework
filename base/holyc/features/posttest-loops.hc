I64 CountDigits(I64 n)
{
  I64 digits = 0;
  do {
    n /= 10;
    digits++;
  } while (n != 0);
  return digits;
}

"%d %d\n", CountDigits(0), CountDigits(2048);
