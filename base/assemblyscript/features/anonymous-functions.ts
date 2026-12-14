// AssemblyScript anonymous functions reference module-level state (no local frame capture).
let activeStep: i32 = 0;

export function makeAdder(step: i32): (value: i32) => i32 {
  activeStep = step;
  return (value: i32): i32 => value + activeStep;
}

const addFive = makeAdder(5);
assert(addFive(7) == 12);

const addTen = makeAdder(10);
assert(addTen(3) == 13);
