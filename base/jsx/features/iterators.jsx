function* filterOdd(source) {
  for (const value of source) {
    if (value % 2 !== 0) {
      yield value
    }
  }
}

function* squareEach(source) {
  for (const value of source) {
    yield value * value
  }
}

export function oddSquareSum(values) {
  let total = 0
  for (const squared of squareEach(filterOdd(values))) {
    total += squared
  }
  return total
}
