function sumAll(...values: number[]): number {
  return values.reduce((total, value) => total + value, 0)
}

console.log(sumAll(1, 2, 3, 4))
console.log(sumAll())
