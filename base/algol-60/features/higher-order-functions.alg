begin
  integer procedure addThree(x); value x; integer x;
    addThree := x + 3;

  integer procedure applyTwice(fn, v);
    integer procedure fn; value v; integer v;
    applyTwice := fn(fn(v));

  outinteger(1, applyTwice(addThree, 4))
end
