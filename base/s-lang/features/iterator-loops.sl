% foreach iterates lazily over arrays and lists without manual index arithmetic
define total_chars(words)
{
   variable total = 0;
   variable word;
   foreach word (words)
   {
      total += strlen(word);
   }
   return total;
}

vmessage("total_chars(words) = %d", total_chars(["ant", "bear", "cat"]));
vmessage("total_chars(empty) = %d", total_chars(String_Type[0]));
