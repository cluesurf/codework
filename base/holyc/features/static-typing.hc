I64 LineTotal(I64 unit_price, I64 quantity)
{
  return unit_price * quantity;
}

I64 total = LineTotal(15, 3);
"%d\n", total;
