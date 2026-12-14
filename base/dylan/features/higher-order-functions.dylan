define function apply-twice (fn :: <function>, value :: <integer>) => (r :: <integer>)
  fn(fn(value))
end function;

apply-twice(method (x) x + 3 end, 4); // 10
