% NULL represents an absent value distinct from "" or 0
define display_name(nickname)
{
   if (nickname == NULL)
   {
      return "guest";
   }
   return nickname;
}

variable nickname = NULL;
vmessage("absent  -> %s", display_name(nickname));
vmessage("present -> %s", display_name("Ada"));
vmessage("empty   -> '%s'", display_name(""));
