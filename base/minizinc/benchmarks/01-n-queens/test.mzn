% Instance data and output harness for 8-Queens
include "code.mzn";

board_size = 8;

output [
  "queens=", show(queen), "\n"
];
