// Regular variables in OpenSCAD are lexically scoped
base = 10;

function add_base(x) = x + base;

function call_with_local_base() =
  let (base = 100)
  add_base(5);

echo(call_with_local_base()); // ECHO: 15 (uses lexical base = 10)
