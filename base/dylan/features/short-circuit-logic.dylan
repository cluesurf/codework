define variable *probe-count* :: <integer> = 0;

define function probe-side-effect () => (flag :: <boolean>)
  *probe-count* := *probe-count* + 1;
  #t
end function;

define function safe-divides (divisor :: <integer>, dividend :: <integer>)
 => (divides :: <boolean>)
  divisor ~= 0 & modulo(dividend, divisor) = 0
end function;

let ok = safe-divides(0, 10);       // #f, skips modulo
let skipped = #t | probe-side-effect(); // #t, *probe-count* stays 0
