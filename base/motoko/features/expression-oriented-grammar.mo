func parity(value : Int) : Text {
  let label : Text = if (value % 2 == 0) {
    "even"
  } else {
    "odd"
  };
  label
};

assert (parity(4) == "even");
assert (parity(7) == "odd");
