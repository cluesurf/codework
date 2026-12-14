% Declarations require explicit types, while index sets (`array[int]`) and
% comprehension or generator loop variables (`n`, `d`) infer their types automatically.
array[int] of int: numbers = [1, 2, 3];

int: total = sum(d in [n * 2 | n in numbers])(d);
constraint assert(total == 12, "expected doubled sum of 12");

solve satisfy;
output [
  "doubled sum = ", show(total), "\n"
];
