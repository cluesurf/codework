% A do-while loop checks its condition after the body so n = 0 still executes once
define count_digits(n)
{
   variable digits = 0;
   do
   {
      digits++;
      n /= 10;
   }
   while (n > 0);
   return digits;
}

vmessage("count_digits(0)    = %d", count_digits(0));
vmessage("count_digits(4096) = %d", count_digits(4096));
