export function inspectIncrements(): Array<i32> {
  let counter: i32 = 5;
  const before: i32 = counter++;
  const after: i32 = ++counter;
  return [before, after, counter];
}

const values = inspectIncrements();
assert(values[0] == 5 && values[1] == 7 && values[2] == 7);
