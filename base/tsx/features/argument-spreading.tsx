export function sumThree(first: number, second: number, third: number): number {
  return first + second + third;
}

const numbers: [number, number, number] = [4, 5, 6];
const secondTriple: [number, number, number] = [10, -3, 2];

console.log(sumThree(...numbers));
console.log(sumThree(...secondTriple));
