function makeAdder(offset) {
  return value => value + offset
}

const addSeven = makeAdder(7)
const addTen = makeAdder(10)

console.log(addSeven(5))
console.log(addTen(5))
