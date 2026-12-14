// Internal module `math-internal.tsx` defines the implementation:
export function clamp(x: number, low: number, high: number): number {
  return Math.min(Math.max(x, low), high);
}

// Facade module `prelude.tsx` publicly reexports it without exposing internals:
// export { clamp } from "./math-internal";
console.log(clamp(15, 0, 10));
console.log(clamp(-2, 0, 10));
