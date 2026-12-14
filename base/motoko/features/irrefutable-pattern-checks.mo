let pair : (Int, Int) = (2, 5);
// Irrefutable tuple pattern always matches and compiles cleanly.
let (x, y) = pair;

let maybeValue : ?Int = ?9;
// Refutable bindings such as `let ?v = maybeValue;` trigger M0145
// (pattern does not cover null); handle refutable shapes via switch.
let unwrapped : Int = switch (maybeValue) {
  case (?v) { v };
  case (null) { 0 };
};

assert (x == 2 and y == 5);
assert (unwrapped == 9);
