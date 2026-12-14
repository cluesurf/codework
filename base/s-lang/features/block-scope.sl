% Outer file-scoped variable shadowed inside a nested scope without mutating the outer binding
private variable total = 10;

private define inner_scope()
{
   variable total = 25;
   return total;
}

define block_scope_demo()
{
   variable inner_total = inner_scope();
   return (inner_total, total);
}

variable inner_val, outer_val;
(inner_val, outer_val) = block_scope_demo();
vmessage("inner=%d outer=%d", inner_val, outer_val);
