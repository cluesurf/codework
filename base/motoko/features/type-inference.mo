import Array "mo:base/Array";

let numbers = [1, 2, 3];
let doubled = Array.map(numbers, func(value) { value * 2 });
var total = 0;

for (value in doubled.vals()) {
  total += value;
};

assert (doubled == [2, 4, 6]);
assert (total == 12);
