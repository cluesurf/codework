import Debug "mo:base/Debug";

func fail(message : Text) : None {
  Debug.trap(message)
};

func requirePositive(n : Int) : Int {
  if (n > 0) {
    n
  } else {
    // None is a subtype of every type, including Int.
    fail("value must be positive")
  }
};

assert (requirePositive(8) == 8);
