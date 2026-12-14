I64 ParsePositive(U8 *text)
{
  I64 value = Str2I64(text);
  if (value <= 0)
    throw('NonPos');
  return value;
}

I64 SafeParse(U8 *text)
{
  I64 result = 0;
  try {
    result = ParsePositive(text);
  } catch {
    Fs->catch_except = TRUE;
    result = 0;
  }
  return result;
}

"%d %d\n", SafeParse("-4"), SafeParse("12");
