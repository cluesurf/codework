// TempleOS JIT-compiles HolyC functions directly to x86-64 machine code on load
I64 SumStep(I64 n)
{
  I64 i, total = 0;
  for (i = 1; i <= n; i++)
    total += i;
  return total;
}

"%d\n", SumStep(100000);
