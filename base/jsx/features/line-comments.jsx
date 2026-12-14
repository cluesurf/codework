// Double an integer value without mutating the caller's input.
export function doubleValue(n) {
  return 2 * n // Multiply the input by 2 directly
}

export function DoubledLabel({ value }) {
  return <span>{doubleValue(value)}</span>
}
