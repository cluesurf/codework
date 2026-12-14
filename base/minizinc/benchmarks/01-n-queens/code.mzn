% Parameterized N-Queens constraint model in MiniZinc
include "globals.mzn";

int: board_size;
array[1..board_size] of var 1..board_size: queen;

constraint alldifferent(queen);
constraint alldifferent([queen[row] + row | row in 1..board_size]);
constraint alldifferent([queen[row] - row | row in 1..board_size]);

solve satisfy;
