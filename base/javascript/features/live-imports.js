// counter.js exports live bindings observed directly by importing modules:
export let count = 0

export function inc() {
  count += 1
}

// In main.js: import { count, inc } from './counter.js'
// Before inc(): count === 0; after inc(): count === 1
inc()
console.log(count)
