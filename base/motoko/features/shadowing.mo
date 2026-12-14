import Int "mo:base/Int";

func parseAndDouble() : Int {
  let value : Text = "42";
  switch (Int.fromText(value)) {
    case (?value) {
      switch (value * 2) {
        case (value) { value };
      }
    };
    case (null) { 0 };
  }
};

assert (parseAndDouble() == 84);
