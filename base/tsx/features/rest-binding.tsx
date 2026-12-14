export function split<T>(values: readonly [T, ...T[]]): { head: T; tail: T[] } {
  const [head, ...tail] = values;
  return { head, tail };
}

console.log(split([10, 20, 30, 40]));
console.log(split([7]));
