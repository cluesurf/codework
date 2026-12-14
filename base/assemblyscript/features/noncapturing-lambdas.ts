export function runNoncapturing(): i32 {
  const bonus: i32 = 5;
  // AssemblyScript lambdas are strictly noncapturing with zero closure allocation.
  const doubleValue = (value: i32): i32 => value * 2;
  // Compile error (AS100): closures cannot capture enclosing local `bonus`.
  // const addBonus = (value: i32): i32 => value + bonus;
  assert(bonus == 5);
  return doubleValue(7);
}

assert(runNoncapturing() == 14);
