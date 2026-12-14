/ Monadic `_` floors a quotient toward negative infinity.
floorDiv:{[numerator;denominator] _numerator%denominator}
truncDiv:{[numerator;denominator]
  $[numerator<0; -_(-numerator)%denominator; _numerator%denominator]}

(floorDiv[7;2]; floorDiv[-7;2]; floorDiv[-7;-2]; truncDiv[-7;2])
/ returns 3 -4 3 -3
