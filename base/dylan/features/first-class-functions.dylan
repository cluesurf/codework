define function add-one (x :: <integer>) => (r :: <integer>) x + 1 end;
define function square (x :: <integer>) => (r :: <integer>) x * x end;

define function run-pipeline (start :: <integer>) => (result :: <integer>)
  let operations = vector(add-one, square);
  reduce(method (acc, fn) fn(acc) end, start, operations)
end function;

run-pipeline(3); // 16
