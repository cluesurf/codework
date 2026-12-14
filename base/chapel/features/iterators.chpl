iter filterOdd(nums: [] int): int {
  for x in nums {
    if x % 2 != 0 then yield x;
  }
}

iter squareAll(values): int {
  for x in values {
    yield x * x;
  }
}

proc oddSquareSum(nums: [] int): int {
  return + reduce squareAll(filterOdd(nums));
}

const total = oddSquareSum([1, 2, 3, 4, 5]);
assert(total == 35);
writeln(total);
