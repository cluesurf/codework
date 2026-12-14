begin
  integer procedure addOne(x); value x; integer x;
    addOne := x + 1;
  integer procedure square(x); value x; integer x;
    square := x * x;
  integer procedure pipeline(f, g, v);
    integer procedure f, g; value v; integer v;
    pipeline := g(f(v));

  outinteger(1, pipeline(addOne, square, 3))
end
