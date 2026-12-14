func applyToTen(transform : Int -> Int) : Int {
  transform(10)
};

// Parameter type Int flows inward into x; return type Int synthesizes outward.
let incremented = applyToTen(func(x) { x + 1 });
let doubled = applyToTen(func(x) { x * 2 });

assert (incremented == 11);
assert (doubled == 20);
