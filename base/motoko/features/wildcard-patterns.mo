func middle<A, B, C>(triple : (A, B, C)) : B {
  let (_, y, _) = triple;
  y
};

assert (middle<Nat, Nat, Nat>((1, 42, 9)) == 42);
assert (middle<Text, Text, Text>(("a", "b", "c")) == "b");
