% Scalar arguments pass by value so local reassignment leaves caller variables untouched
define add_ten_locally(amount)
{
   amount = amount + 10;
   return amount;
}

variable price = 50;
variable updated = add_ten_locally(price);
vmessage("returned=%d caller_price=%d", updated, price);
