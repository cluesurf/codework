func firstDoubledOverTen(numbers : [Int]) : Int {
  label search : Int {
    for (n in numbers.vals()) {
      if (n > 10) {
        break search (n * 2);
      };
    };
    0
  }
};

assert (firstDoubledOverTen([3, 7, 12, 19]) == 24);
assert (firstDoubledOverTen([1, 2, 11]) == 22);
