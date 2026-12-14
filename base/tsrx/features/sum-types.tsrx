export type Shape =
  | { kind: 'circle'; radius: number }
  | { kind: 'rectangle'; width: number; height: number }

export function area(shape: Shape): number {
  switch (shape.kind) {
    case 'circle':
      return Math.PI * shape.radius * shape.radius
    case 'rectangle':
      return shape.width * shape.height
  }
}

console.log(area({ kind: 'circle', radius: 2.0 }))
console.log(area({ kind: 'rectangle', width: 3.0, height: 4.0 }))
