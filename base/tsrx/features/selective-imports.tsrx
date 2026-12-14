// stats.tsrx exports min, max, and abs.
// Callers selectively import only the symbols they need:
// import { min, max } from './stats'
export function min(a: number, b: number): number {
  return a < b ? a : b
}

export function max(a: number, b: number): number {
  return a > b ? a : b
}

// Referencing `abs(-3)` without importing it is a compile-time error.
console.log(min(3, 7), max(3, 7))
