import Nat "mo:base/Nat";

func resolvePort(raw : Text) : Nat {
  let port : Nat = label cfg : Nat {
    if (raw == "") {
      break cfg 8080;
    };
    switch (Nat.fromText(raw)) {
      case (?parsed) { break cfg parsed };
      case (null) { 8080 };
    }
  };
  port
};

assert (resolvePort("") == 8080);
assert (resolvePort("9000") == 9000);
