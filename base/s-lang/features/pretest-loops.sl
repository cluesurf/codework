% while tests its condition before entering the loop body
define halvings(n)
{
   variable steps = 0;
   while (n > 1)
   {
      n /= 2;
      steps++;
   }
   return steps;
}

vmessage("halvings(16) = %d", halvings(16));
vmessage("halvings(1)  = %d", halvings(1));
