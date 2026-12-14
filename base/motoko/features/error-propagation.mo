import Nat "mo:base/Nat";
import Result "mo:base/Result";

func parsePort(raw : Text) : Result.Result<Nat, Text> {
  switch (Nat.fromText(raw)) {
    case (?port) { #ok(port) };
    case (null) { #err("invalid port") };
  }
};

func checkPrivileged(port : Nat) : Result.Result<Nat, Text> {
  if (port < 1024) { #err("privileged port") } else { #ok(port) }
};

func openPort(raw : Text) : Result.Result<Nat, Text> {
  Result.chain<Nat, Nat, Text>(parsePort(raw), checkPrivileged)
};

assert (openPort("8080") == #ok(8080));
assert (openPort("80") == #err("privileged port"));
