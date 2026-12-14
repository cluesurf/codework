% Array indexing is checked against the declared index set on every lookup.
array[0..2] of int: nums = array1d(0..2, [10, 20, 30]);

function int: read_at(array[int] of int: values, int: index) =
  values[index];

int: last_value = read_at(nums, 2);
% Evaluating `read_at(nums, 5)` halts with an array index out-of-bounds error.

constraint assert(last_value == 30, "expected nums[2] == 30");

solve satisfy;
output [
  "read_at(nums, 2) = ", show(last_value), "\n"
];
