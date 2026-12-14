type NumericOp = (value: number) => number

const addOne: NumericOp = x => x + 1
const square: NumericOp = x => x * x

function applyAll(operations: NumericOp[], start: number): number {
  return operations.reduce((acc, fn) => fn(acc), start)
}

console.log(applyAll([addOne, square], 3))
