// Untyped helper returns <object> dynamically
define function load-raw (flag)
  if (flag) 21 else "bad" end if
end function;

// Statically typed callee enforces <integer> at the call boundary
define function double-count (n :: <integer>) => (result :: <integer>)
  n * 2
end function;

double-count(load-raw(#t)); // 42
// double-count(load-raw(#f)) signals <type-error> at runtime
