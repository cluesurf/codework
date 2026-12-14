I64 base = 10;

I64 AddBase(I64 x)
{
  return x + base;
}

I64 Caller()
{
  I64 base = 100;
  return AddBase(5);
}

"%d\n", Caller;
