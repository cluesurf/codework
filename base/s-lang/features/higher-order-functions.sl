% Higher-order functions accept function references and apply them dynamically
define apply_twice(operation, value)
{
   return (@operation)((@operation)(value));
}

define add_three(x) { return x + 3; }
define double_num(x) { return x * 2; }

vmessage("apply_twice(add_three, 4)  = %d", apply_twice(&add_three, 4));
vmessage("apply_twice(double_num, 3) = %d", apply_twice(&double_num, 3));
