export function manhattan({ x, y }) {
  return Math.abs(x) + Math.abs(y)
}

export function DistanceBadge({ x, y }) {
  return <output>{manhattan({ x, y })}</output>
}
