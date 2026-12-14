define function divmod (dividend :: <integer>, divisor :: <integer>)
 => (quotient :: <integer>, remainder :: <integer>)
  truncate/(dividend, divisor)
end function;

let (q, r) = divmod(17, 5); // q = 3, r = 2
