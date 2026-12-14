func applyTwice(transform : Int -> Int, value : Int) : Int {
  transform(transform(value))
};

assert (applyTwice(func(x) { x + 3 }, 4) == 10);
assert (applyTwice(func(x) { x * 2 }, 3) == 12);
