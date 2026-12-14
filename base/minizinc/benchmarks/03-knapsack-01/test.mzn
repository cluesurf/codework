% Instance data and output harness for 6-item 0/1 Knapsack (optimal value 63)
include "code.mzn";

item_count = 6;
capacity = 15;
item_weight = [2, 3, 4, 5, 9, 7];
item_value = [10, 14, 16, 20, 35, 29];

output [
  "total_value=", show(total_value),
  " total_weight=", show(total_weight),
  " chosen=", show(chosen), "\n"
];
