% if / else if / else executes exactly one branch matching the sign of n
define record_sign(n, log)
{
   if (n > 0)
   {
      list_append(log, "pos");
   }
   else if (n == 0)
   {
      list_append(log, "zero");
   }
   else
   {
      list_append(log, "neg");
   }
}

variable log = {};
record_sign(4, log);
record_sign(0, log);
record_sign(-9, log);
vmessage("signs = %s, %s, %s", log[0], log[1], log[2]);
