export function hypotenuse(width, height) {
  function square(value) {
    return value * value
  }
  return Math.sqrt(square(width) + square(height))
}

export function TriangleMetric({ width, height }) {
  return <output>{hypotenuse(width, height)}</output>
}
