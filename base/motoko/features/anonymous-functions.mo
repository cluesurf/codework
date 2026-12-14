func makeAdder(step : Int) : Int -> Int {
  func(value : Int) : Int {
    value + step
  }
};

let addFive = makeAdder(5);

assert (addFive(7) == 12);
assert (makeAdder(10)(3) == 13);
