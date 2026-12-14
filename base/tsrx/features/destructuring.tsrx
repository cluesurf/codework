export interface Point {
  x: number
  y: number
}

const point: Point = { x: 3, y: 4 }
const entry: readonly [string, number] = ['Ada', 42]

const { x, y } = point
const [name, score] = entry

console.log(x, y, name, score)
