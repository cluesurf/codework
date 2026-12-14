export function lookupUpdatedScore(name: string): i32 {
  const scores = new Map<string, i32>();
  scores.set("ada", 95);
  scores.set("lin", 88);
  scores.set("sam", 91);
  scores.set("lin", 92);
  return scores.has(name) ? scores.get(name) : -1;
}

assert(lookupUpdatedScore("lin") == 92);
assert(lookupUpdatedScore("ada") == 95);
