// Module `counter.tsx` exports a live mutable ES binding:
export let count = 0;

export function inc(): void {
  count += 1;
}

// In `main.tsx`:
// import { count, inc } from "./counter";
// count === 0; inc(); count === 1 (reads reflect live updates directly)
inc();
console.log(count);
