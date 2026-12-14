% Runtime values carry their own types, allowing variables to rebind across types
define dynamic_sequence()
{
   variable slot = 10;
   variable sum_value = slot + 5;
   slot = "ten";
   variable len_value = strlen(slot);
   return [sum_value, len_value];
}

variable result = dynamic_sequence();
vmessage("dynamic_sequence() = [%d, %d]", result[0], result[1]);
