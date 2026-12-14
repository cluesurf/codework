// Internal module `math-internal.ts` defines `clamp`.
namespace mathInternal {
  export function clamp(value: i32, low: i32, high: i32): i32 {
    if (value < low) return low;
    if (value > high) return high;
    return value;
  }
}

// Facade module `prelude.ts` reexports it:
// export { clamp } from "./math-internal";
namespace prelude {
  export const clamp = mathInternal.clamp;
}

assert(prelude.clamp(15, 0, 10) == 10);
assert(prelude.clamp(-2, 0, 10) == 0);
