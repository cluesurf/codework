U0 MutateViaPointer()
{
  I64 count = 10;
  I64 *ptr = &count;
  *ptr = 25;
  "%d\n", count;
}

MutateViaPointer;
