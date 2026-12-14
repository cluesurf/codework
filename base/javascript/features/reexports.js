// math-internal.js defines clamp(x, low, high)
export function clamp(x, low, high) {
  return Math.min(Math.max(x, low), high)
}

// prelude.js publicly reexports it: export { clamp } from './math-internal.js'
console.log(clamp(15, 0, 10), clamp(-2, 0, 10))
