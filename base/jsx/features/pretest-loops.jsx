export function halvings(n) {
  let value = n
  let steps = 0
  while (value > 1) {
    value = Math.trunc(value / 2)
    steps += 1
  }
  return steps
}

export const samples = [halvings(16), halvings(1)]
