let firstEven = (nums: Array<num>): num => {
  for n in nums {
    if n % 2 == 0 {
      return n;
    }
  }
  return -1;
};

assert(firstEven([3, 7, 4, 8]) == 4);
assert(firstEven([1, 3, 5]) == -1);
