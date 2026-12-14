export function clamp(value, low, high) {
  if (value < low) {
    return low
  }
  if (value > high) {
    return high
  }
  return value
}

export function Meter({ value, low = 0, high = 10 }) {
  return <output>{clamp(value, low, high)}</output>
}
