func secondValue<A, B>(pair : (A, B)) : B {
  let (_, second) = pair;
  second
};

assert (secondValue<Nat, Nat>((10, 42)) == 42);
assert (secondValue<Text, Text>(("skip", "keep")) == "keep");
