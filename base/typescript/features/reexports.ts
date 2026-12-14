// math-internal.ts defines clamp(x, low, high)
export function clamp(x: number, low: number, high: number): number {
  return Math.min(Math.max(x, low), high)
}

// prelude.ts reexports selected bindings as a public facade:
// export { clamp } from './math-internal.js'
console.log(clamp(15, 0, 10), clamp(-2, 0, 10))
