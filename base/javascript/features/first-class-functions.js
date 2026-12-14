const addOne = x => x + 1
const square = x => x * x

function applyAll(operations, start) {
  return operations.reduce((acc, fn) => fn(acc), start)
}

console.log(applyAll([addOne, square], 3))
