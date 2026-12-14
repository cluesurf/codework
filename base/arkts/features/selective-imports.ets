import { min, max } from "./stats";

export function rangeLimits(first: number, second: number): [number, number] {
  return [min(first, second), max(first, second)];
}

// Calling abs(-3) here fails at compile time because only min and max were imported.
console.log(min(3, 7), max(3, 7));
