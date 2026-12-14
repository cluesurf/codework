// counter.ts exports: export let count = 0; export function inc() { count += 1 }
export let count = 0

export function inc(): void {
  count += 1
}

// main.ts:
// import { count, inc } from './counter.js'
// count === 0; inc(); count === 1 (live ES module binding)
inc()
console.log(count)
