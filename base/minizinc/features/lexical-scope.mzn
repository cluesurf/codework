% Free names inside functions resolve against their surrounding lexical scope.
int: base = 10;

function int: add_base(int: x) =
  x + base;

function int: call_with_local_base(int: x) =
  let {
    int: base = 100;
  } in add_base(x);

int: result = call_with_local_base(5);
constraint assert(result == 15, "add_base must read outer lexical base = 10");

solve satisfy;
output [
  "call_with_local_base(5) = ", show(result), "\n"
];
