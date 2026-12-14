// stats.ts exports min, max, and abs; callers import only what they need:
// import { min, max } from './stats.js'
export function min(a: number, b: number): number {
  return a < b ? a : b
}

export function max(a: number, b: number): number {
  return a > b ? a : b
}

console.log(min(3, 7), max(3, 7))
