export function makeAdder(step: number): (value: number) => number {
  return (value: number): number => value + step;
}

const addFive: (value: number) => number = makeAdder(5);
console.log(addFive(7));
console.log(makeAdder(10)(3));
