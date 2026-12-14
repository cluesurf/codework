import Nat "mo:base/Nat";
import Result "mo:base/Result";

func parsePort(raw : Text) : ?Nat {
  do ? {
    let port = Nat.fromText(raw)!;
    if (port >= 1 and port <= 65535) {
      port
    } else {
      (null : ?Nat)!
    }
  }
};

func sumPorts(first : Text, second : Text) : Result.Result<Nat, Text> {
  let maybeSum : ?Nat = do ? {
    let left = parsePort(first)!;
    let right = parsePort(second)!;
    left + right
  };
  switch (maybeSum) {
    case (?total) { #ok(total) };
    case (null) { #err("invalid port") };
  }
};

assert (sumPorts("8000", "80") == #ok(8080));
assert (sumPorts("bad", "80") == #err("invalid port"));
