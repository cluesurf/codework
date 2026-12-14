func firstEven(numbers : [Int]) : Int {
  for (value in numbers.vals()) {
    if (value % 2 == 0) {
      return value;
    };
  };
  -1
};

assert (firstEven([1, 3, 8, 10]) == 8);
assert (firstEven([1, 3, 5]) == -1);
