function split(values: number[]): { head: number | undefined; tail: number[] } {
  const [head, ...tail] = values
  return { head, tail }
}

console.log(split([10, 20, 30, 40]))
console.log(split([7]))
