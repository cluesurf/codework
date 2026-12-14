// Apply a passed unary function twice to an initial value
function apply_twice(fn, value) =
  fn(fn(value));

result = apply_twice(function (x) x + 3, 4);
echo(result); // ECHO: 10
