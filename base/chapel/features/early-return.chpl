proc first_even(nums: [] int): int {
  for value in nums {
    if value % 2 == 0 {
      return value;
    }
  }
  return -1;
}

assert(first_even([1, 3, 8, 10]) == 8);
assert(first_even([1, 3, 5]) == -1);
writeln(first_even([1, 3, 8, 10]));
writeln(first_even([1, 3, 5]));
