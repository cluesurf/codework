# Nix evaluates thunks lazily and memoizes each forced binding once.
let
  addSelf = lazyValue: lazyValue + lazyValue;
  ignoreFirst = lazyValue: fallback: fallback;
  computeScore = builtins.trace "computeScore evaluated" 21;
  ignored = ignoreFirst (throw "unused thunk is never forced") 9;
  doubled = addSelf computeScore;
in
assert ignored == 9;
assert doubled == 42;
{
  inherit ignored doubled;
}
