// Function literals capture lexical variables as closures
function make_adder(step) =
  function (x) x + step;

add_five = make_adder(5);
echo(add_five(7)); // ECHO: 12
