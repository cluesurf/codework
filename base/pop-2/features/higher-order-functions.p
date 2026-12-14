comment Pass a unary function into apply_twice and invoke it twice;
function apply_twice fn value;
  fn(fn(value))
end;

apply_twice(lambda x; x + 3 end, 4) =>
