function string parity(int value) {
  label = if (mod(value, 2) == 0) {
    "even"
  } else {
    "odd"
  };
  label
}

println(parity(4));
println(parity(7));
