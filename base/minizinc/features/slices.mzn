% Contiguous array slices use inclusive index-set bounds (`1..3` yields [20, 30, 40]).
array[0..4] of int: items = array1d(0..4, [10, 20, 30, 40, 50]);

array[int] of int: middle = items[1..3];
int: slice_sum = sum(middle);

constraint assert(slice_sum == 90, "expected slice sum of 90");

solve satisfy;
output [
  "items[1..3] = ", show(middle), "\n",
  "sum(items[1..3]) = ", show(slice_sum), "\n"
];
