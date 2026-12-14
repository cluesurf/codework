I64 AddTenLocally(I64 amount)
{
  amount = amount + 10;
  return amount;
}

I64 price = 50;
I64 updated = AddTenLocally(price);
"updated=%d price=%d\n", updated, price;
