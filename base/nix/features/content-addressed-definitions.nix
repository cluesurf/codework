# Nix hashes normalized expression/output content independently of local alias names.
let
  double = x: x * 2;
  timesTwo = x: x * 2;
  quad = fn: x: fn (fn x);
  canonicalHash = fn: builtins.hashString "sha256" (toString (quad fn 5));
in
assert quad double 5 == 20;
assert canonicalHash double == canonicalHash timesTwo;
{
  value = quad timesTwo 5;
  hashBefore = canonicalHash double;
  hashAfter = canonicalHash timesTwo;
}
