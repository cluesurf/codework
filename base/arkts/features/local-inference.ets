export function summarize(): number {
  const count = 42;
  const scores = [1.5, 2.5];
  return count + scores.length;
}

console.log(summarize());
