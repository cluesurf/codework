function* fibonacci(): Generator<number> {
  let current = 0
  let next = 1
  while (true) {
    yield current
    ;[current, next] = [next, current + next]
  }
}

const sequence = fibonacci()
const firstSix = Array.from({ length: 6 }, () => sequence.next().value)
console.log(firstSix)
