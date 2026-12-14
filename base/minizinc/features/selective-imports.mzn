% Include only the needed global constraint files instead of all of globals.mzn.
include "minimum.mzn";
include "maximum.mzn";

array[1..2] of int: pair = [3, 7];
var 1..10: smallest;
var 1..10: largest;

constraint minimum(smallest, pair);
constraint maximum(largest, pair);

% Unincluded globals (such as alldifferent) remain unbound at compile time.
solve satisfy;
output [
  "min(3, 7) = ", show(smallest), "\n",
  "max(3, 7) = ", show(largest), "\n"
];
