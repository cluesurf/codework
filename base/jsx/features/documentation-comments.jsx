/**
 * Doubles a numeric value.
 *
 * @param {number} n - Input integer to double.
 * @returns {number} Twice the input value.
 */
export function double(n) {
  return n * 2
}

export function DoubleDisplay({ n = 6 }) {
  return <output>{double(n)}</output>
}
