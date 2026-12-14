% Structured try / catch exception handling with throw
define parse_positive(text)
{
   variable value = integer(text);
   if (value <= 0)
   {
      throw InvalidParmError, "value must be positive";
   }
   return value;
}

define safe_positive(text)
{
   variable err;
   try (err)
   {
      return parse_positive(text);
   }
   catch InvalidParmError:
   {
      return 0;
   }
}

vmessage("safe_positive(12) = %d", safe_positive("12"));
vmessage("safe_positive(-4) = %d", safe_positive("-4"));
