// Module `stats.tsx` exports min, max, and abs; callers selectively import only what they use:
// import { min, max } from "./stats";
// abs(-3) -> compile error: Cannot find name 'abs'.
export function min(first: number, second: number): number {
  return first < second ? first : second;
}

export function max(first: number, second: number): number {
  return first > second ? first : second;
}

console.log(min(3, 7), max(3, 7));
