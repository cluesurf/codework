export function unpackDemo() {
  const point = { x: 3, y: 4 }
  const pair = ['Ada', 42]
  const { x, y } = point
  const [name, score] = pair
  return { x, y, name, score }
}

export function PlayerCard() {
  const { x, y, name, score } = unpackDemo()
  return <div data-point={`${x},${y}`}>{`${name}: ${score}`}</div>
}
