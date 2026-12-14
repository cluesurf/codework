export type Point = [x: number, y: number]

export function sumCoordinates(point: Point): number {
  const [x] = point
  const y = point[1]
  return x + y
}

const point: Point = [3, 4]
console.log(point[0], point[1], sumCoordinates(point))
