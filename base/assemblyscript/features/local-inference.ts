export function summarize(): i32 {
  const count = 42;
  const scores = [1.5, 2.5];
  return count + scores.length;
}

assert(summarize() == 44);
