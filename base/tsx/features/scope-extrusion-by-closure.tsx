export function makeAdder(offset: number): (value: number) => number {
  const capturedOffset = offset;
  return (value: number): number => value + capturedOffset;
}

const addSeven = makeAdder(7);
const addTen = makeAdder(10);

console.log(addSeven(5));
console.log(addTen(5));
