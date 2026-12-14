type Point2D = [number, number]

function manhattan(point: Point2D): number {
  return Math.abs(point[0]) + Math.abs(point[1])
}

const raw: [number, number] = [3.0, 4.0]
console.log(manhattan(raw))
