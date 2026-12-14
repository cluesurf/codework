// Functions are first-class values that can live inside vectors
add_one = function (x) x + 1;
square = function (x) x * x;
ops = [add_one, square];

function pipe(fns, value, i = 0) =
  i >= len(fns) ? value : pipe(fns, fns[i](value), i + 1);

echo(pipe(ops, 3)); // ECHO: 16 (3 -> 4 -> 16)
