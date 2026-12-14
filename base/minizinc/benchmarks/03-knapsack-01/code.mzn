% Parameterized 0/1 Knapsack optimization model in MiniZinc
int: item_count;
int: capacity;
array[1..item_count] of int: item_weight;
array[1..item_count] of int: item_value;

array[1..item_count] of var 0..1: chosen;

var int: total_weight = sum(index in 1..item_count)(item_weight[index] * chosen[index]);
var int: total_value = sum(index in 1..item_count)(item_value[index] * chosen[index]);

constraint total_weight <= capacity;

solve maximize total_value;
