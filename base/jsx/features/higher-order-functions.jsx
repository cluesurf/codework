export function applyTwice(operation, value) {
  return operation(operation(value))
}

export const added = applyTwice((x) => x + 3, 4)
export const doubled = applyTwice((x) => x * 2, 3)

export function TwiceSummary() {
  return <output>{`${added}, ${doubled}`}</output>
}
