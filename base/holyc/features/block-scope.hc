U0 DemoBlockScope()
{
  I64 total = 10;
  I64 inner_total = 0;
  {
    I64 total = 25;
    inner_total = total;
  }
  "(%d, %d)\n", inner_total, total;
}

DemoBlockScope;
