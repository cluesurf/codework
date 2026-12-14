function makeAdder(step: number): (value: number) => number {
  return value => value + step
}

const addFive = makeAdder(5)
console.log(addFive(7))
