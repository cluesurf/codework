export function sumPair(a, b) {
  const left = a + 1
  const right = b + 1
  return left + right
}

export function PairSum({ a, b }) {
  return <output>{sumPair(a, b)}</output>
}
