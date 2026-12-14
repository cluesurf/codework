// HolyC applies binary operators infix and named functions in prefix form
Bool Divides(I64 a, I64 b)
{
  return (b % a) == 0;
}

Bool via_fn = Divides(3, 12);
Bool via_op = (12 % 3) == 0;
"%d %d\n", via_fn, via_op;
