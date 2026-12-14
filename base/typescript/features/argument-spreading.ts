function sumThree(first: number, second: number, third: number): number {
  return first + second + third
}

const numbers: [number, number, number] = [4, 5, 6]
console.log(sumThree(...numbers))
console.log(sumThree(...([10, -3, 2] as const)))
