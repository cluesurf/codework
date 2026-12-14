% Explicit curly-brace blocks group statements in S-Lang control flow
define clamp(value, low, high)
{
   if (value < low)
   {
      return low;
   }
   else if (value > high)
   {
      return high;
   }
   else
   {
      return value;
   }
}

vmessage("clamp(15, 0, 10) = %d", clamp(15, 0, 10));
vmessage("clamp(-3, 0, 10) = %d", clamp(-3, 0, 10));
vmessage("clamp(7, 0, 10)  = %d", clamp(7, 0, 10));
