% Skip negative entries with continue while summing positive values
define sum_positive(items)
{
   variable total = 0;
   variable x;
   foreach x (items)
   {
      if (x < 0)
      {
         continue;
      }
      total += x;
   }
   return total;
}

vmessage("sum_positive([3, -1, 4, -2, 5]) = %d", sum_positive([3, -1, 4, -2, 5]));
vmessage("sum_positive([-5, -1])          = %d", sum_positive([-5, -1]));
