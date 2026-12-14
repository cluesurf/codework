import Nat "mo:base/Nat";
import Result "mo:base/Result";

func parsePort(text : Text) : Result.Result<Nat, Text> {
  switch (Nat.fromText(text)) {
    case (null) { #err("invalid port") };
    case (?port) {
      if (port >= 1 and port <= 65535) {
        #ok(port)
      } else {
        #err("out of range")
      }
    };
  }
};

assert (parsePort("8080") == #ok(8080));
assert (parsePort("0") == #err("out of range"));
assert (parsePort("abc") == #err("invalid port"));
