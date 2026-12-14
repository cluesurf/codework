import Int "mo:base/Int";

func manhattan({ x : Int; y : Int }) : Nat {
  Int.abs(x) + Int.abs(y)
};

assert (manhattan({ x = -3; y = 4 }) == 7);
assert (manhattan({ x = 0; y = 5 }) == 5);
