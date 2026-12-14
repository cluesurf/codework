// Plain JavaScript wraps functions directly until TC39 Stage 3 decorators ship unflagged.
const history = []

function traceCalls(target) {
  return function traced(value) {
    history.push(value)
    return target(value)
  }
}

const triple = traceCalls((value) => value * 3)

console.log(triple(4), [...history])
console.log(triple(7), [...history])
