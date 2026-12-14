% Construct an ordered sequence directly from an array literal and inspect its bounds.
array[1..5] of int: primes = [2, 3, 5, 7, 11];

function tuple(int, int, int): inspect_primes(array[int] of int: values) =
  (length(values), values[min(index_set(values))], values[max(index_set(values))]);

tuple(int, int, int): summary = inspect_primes(primes);
constraint assert(summary == (5, 2, 11), "expected (5, 2, 11)");

solve satisfy;
output [
  "inspect_primes = ", show(summary), "\n"
];
