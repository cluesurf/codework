% Variadic functions pop all caller arguments from the stack with __pop_args(_NARGS)
define sum_all()
{
   variable args = __pop_args(_NARGS);
   variable total = 0;
   variable item;
   foreach item (args)
   {
      total += item.value;
   }
   return total;
}

vmessage("sum_all(1, 2, 3, 4) = %d", sum_all(1, 2, 3, 4));
vmessage("sum_all()           = %d", sum_all());
