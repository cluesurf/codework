% Function references (&name) are ordinary values stored in arrays and invoked with (@op)
define add_one(x)
{
   return x + 1;
}

define square(x)
{
   return x * x;
}

define apply_all(operations, value)
{
   variable operation;
   foreach operation (operations)
   {
      value = (@operation)(value);
   }
   return value;
}

variable pipeline = [&add_one, &square];
vmessage("apply_all([add_one, square], 3) = %d", apply_all(pipeline, 3));
