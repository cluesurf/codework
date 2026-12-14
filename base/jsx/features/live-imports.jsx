// counter.jsx exports a live mutable binding observed directly by importers.
export let count = 0

export function inc() {
  count += 1
}

// In main.jsx: import { count, inc } from './counter.jsx'
// Reading count yields 0 before inc() and 1 immediately after inc().
export function CounterSnapshot() {
  return <output>{count}</output>
}
