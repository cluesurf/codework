comment Functions stored in a list and applied sequentially to 3;
function add_one x; x + 1 end;
function square x; x * x end;

vars ops value f;
[% add_one, square %] -> ops;
3 -> value;
while not(null(ops)) do
  hd(ops) -> f;
  f(value) -> value;
  tl(ops) -> ops
close;
value =>
