export function circleArea(radius) {
  const π = 3.14159
  const δ = radius * radius
  return π * δ
}

export function CircleMetric({ radius }) {
  return <output>{circleArea(radius)}</output>
}
