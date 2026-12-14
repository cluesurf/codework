% Arrays accept arbitrary integer index ranges including negative lower bounds.
array[-2..2] of int: temps = array1d(-2..2, [-10, -5, 0, 5, 10]);

function int: sum_extremes(array[-2..2] of int: readings) =
  readings[-2] + readings[2];

int: coldest = temps[-2];
int: extremes_sum = sum_extremes(temps);

constraint assert(coldest == -10 /\ extremes_sum == 0, "custom lower bound check failed");

solve satisfy;
output [
  "temps[-2] = ", show(coldest), "\n",
  "sum_extremes = ", show(extremes_sum), "\n"
];
