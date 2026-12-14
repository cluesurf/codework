function make_adder(int step) {
  return function(int x) {
    return x + step;
  };
}

int run_adder() {
  function add_five = make_adder(5);
  return evaluate(add_five, 7);
}
