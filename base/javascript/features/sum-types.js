function area(shape) {
  switch (shape.kind) {
    case 'circle':
      return Math.PI * shape.radius * shape.radius
    case 'rectangle':
      return shape.width * shape.height
    default:
      throw new Error(`Unknown shape: ${shape.kind}`)
  }
}

console.log(area({ kind: 'circle', radius: 2.0 }).toFixed(5))
console.log(area({ kind: 'rectangle', width: 3.0, height: 4.0 }).toFixed(1))
