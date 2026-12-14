// Module `stats.ts` exports `min`, `max`, and `abs`.
// Callers selectively import only the symbols they need:
// import { min, max } from "./stats";
export function min(first: i32, second: i32): i32 {
  return first < second ? first : second;
}

export function max(first: i32, second: i32): i32 {
  return first > second ? first : second;
}

assert(min(3, 7) == 3);
assert(max(3, 7) == 7);
// Calling `stats.abs(-3)` fails to compile when `abs` is not imported.
