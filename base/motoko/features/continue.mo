func sumPositive(items : [Int]) : Int {
  var total : Int = 0;
  for (item in items.vals()) {
    if (item < 0) {
      continue;
    };
    total += item;
  };
  total
};

assert (sumPositive([3, -1, 4, -2, 5]) == 12);
assert (sumPositive([-5, -1]) == 0);
