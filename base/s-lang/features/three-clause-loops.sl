% C-style three-clause for loop sums powers of two below a limit
define sum_powers_below(limit)
{
   variable total = 0;
   variable x;
   for (x = 1; x < limit; x *= 2)
   {
      total += x;
   }
   return total;
}

vmessage("sum_powers_below(100) = %d", sum_powers_below(100));
vmessage("sum_powers_below(10)  = %d", sum_powers_below(10));
