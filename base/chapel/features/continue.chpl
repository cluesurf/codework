proc sum_positive(items: [] int): int {
  var total = 0;
  for value in items {
    if value < 0 {
      continue;
    }
    total += value;
  }
  return total;
}

const items = [3, -1, 4, -2, 5];
assert(sum_positive(items) == 12);
assert(sum_positive([-5, -1]) == 0);
writeln(sum_positive(items));
