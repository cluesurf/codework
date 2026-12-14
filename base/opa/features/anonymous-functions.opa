function makeAdder(int step) {
  function(int value) {
    value + step
  }
}

addFive = makeAdder(5);
println("{addFive(7)}");
println("{makeAdder(10)(3)}");
