func halvings(start : Nat) : Nat {
  var n : Nat = start;
  var steps : Nat = 0;
  while (n > 1) {
    n := n / 2;
    steps += 1;
  };
  steps
};

assert (halvings(16) == 4);
assert (halvings(1) == 0);
