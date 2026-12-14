// stats.js exports min, max, and abs; callers import only selected bindings:
// import { min, max } from './stats.js'
export function min(a, b) {
  return a < b ? a : b
}

export function max(a, b) {
  return a > b ? a : b
}

console.log(min(3, 7), max(3, 7))
