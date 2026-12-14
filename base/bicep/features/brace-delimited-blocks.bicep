func clamp(value int, low int, high int) int =>
  value < low ? low : value > high ? high : value

output clamped object = {
  below: clamp(-4, 0, 10)
  inside: clamp(6, 0, 10)
  above: clamp(25, 0, 10)
}
