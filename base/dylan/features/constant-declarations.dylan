define constant $max-retries :: <integer> = 3;

define function total-attempts (extra :: <integer>) => (attempts :: <integer>)
  $max-retries + extra
end function;

total-attempts(2); // 5
