const addOne = (value) => value + 1
const square = (value) => value * value

export function applyAll(operations, initial) {
  return operations.reduce((current, operation) => operation(current), initial)
}

export const result = applyAll([addOne, square], 3)
