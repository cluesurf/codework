export function split(items: number[]): [number, number[]] {
  const [head, ...tail] = items;
  return [head, tail];
}

console.log(split([10, 20, 30, 40]));
console.log(split([7]));
