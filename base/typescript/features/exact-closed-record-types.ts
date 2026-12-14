type Point2D = { x: number; y: number }

function sumPoint(point: Point2D): number {
  return point.x + point.y
}

console.log(sumPoint({ x: 3, y: 4 }))
// Excess property check rejects fresh object literal { x: 3, y: 4, z: 5 } with TS2353.
