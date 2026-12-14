comment Return an anonymous closure capturing step via partial application;
function make_adder step;
  (lambda s x; x + s end)(% step %)
end;

vars add_five;
make_adder(5) -> add_five;
add_five(7) =>
