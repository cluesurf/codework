export interface Coord {
  x: number
  y: number
}

export function manhattan({ x, y }: Coord): number {
  return Math.abs(x) + Math.abs(y)
}

console.log(manhattan({ x: -3, y: 4 }))
console.log(manhattan({ x: 0, y: 5 }))
