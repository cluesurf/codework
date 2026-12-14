int apply_twice(function fn, int value) {
  return evaluate(fn, evaluate(fn, value));
}

int run_higher_order() {
  return apply_twice(function(int x) { return x + 3; }, 4);
}
