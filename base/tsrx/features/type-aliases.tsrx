export type Point2D = readonly [number, number]

export function manhattan(point: Point2D): number {
  return Math.abs(point[0]) + Math.abs(point[1])
}

console.log(manhattan([3.0, 4.0]))
