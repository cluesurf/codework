module Stats = {
  let min = (a: int, b: int): int => a < b ? a : b
  let max = (a: int, b: int): int => a > b ? a : b
  let abs = (x: int): int => x < 0 ? -x : x
}

// Narrow the module signature so only `min` and `max` enter scope.
module SelectedStats: {
  let min: (int, int) => int
  let max: (int, int) => int
} = Stats

open SelectedStats

// `abs(-3)` is an unbound-value compile error because `abs` was excluded.
assert(min(3, 7) == 3)
assert(max(3, 7) == 7)
Console.log((min(3, 7), max(3, 7)))
