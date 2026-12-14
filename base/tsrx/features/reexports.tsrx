// math_internal.tsrx defines clamp(x, lo, hi):
export function clamp(x: number, lo: number, hi: number): number {
  return Math.min(Math.max(x, lo), hi)
}

// prelude.tsrx publicly reexports clamp so callers never import math_internal:
// export { clamp } from './math_internal'
// main.tsrx imports from prelude:
// import { clamp } from './prelude'
console.log(clamp(15, 0, 10))
console.log(clamp(-2, 0, 10))
