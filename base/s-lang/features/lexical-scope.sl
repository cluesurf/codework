% Functions resolve free variables against their enclosing definition scope
private variable base = 10;

define add_base(x)
{
   return x + base;
}

define run_caller()
{
   variable base = 100;
   return add_base(5);
}

vmessage("add_base(5) = %d", run_caller());
