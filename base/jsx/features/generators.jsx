export function* fibonacci() {
  let current = 0
  let next = 1
  while (true) {
    yield current
    ;[current, next] = [next, current + next]
  }
}

export function take(count, sequence) {
  const output = []
  for (const value of sequence) {
    output.push(value)
    if (output.length >= count) {
      break
    }
  }
  return output
}

export const firstSix = take(6, fibonacci())
