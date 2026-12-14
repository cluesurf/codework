% Return immediately upon finding the first even integer
define first_even(nums)
{
   variable n;
   foreach n (nums)
   {
      if ((n mod 2) == 0)
      {
         return n;
      }
   }
   return -1;
}

vmessage("first_even([1, 3, 8, 10]) = %d", first_even([1, 3, 8, 10]));
vmessage("first_even([1, 3, 5])     = %d", first_even([1, 3, 5]));
