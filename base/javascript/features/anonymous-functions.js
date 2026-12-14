function makeAdder(step) {
  return (value) => value + step
}

const addFive = makeAdder(5)
console.log(addFive(7))
console.log(makeAdder(10)(3))
