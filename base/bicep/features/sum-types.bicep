@discriminator('kind')
type Shape = Circle | Rectangle

type Circle = {
  kind: 'circle'
  radius: int
}

type Rectangle = {
  kind: 'rectangle'
  width: int
  height: int
}

func area(shape Shape) int =>
  shape.kind == 'circle' ? (314 * shape.radius * shape.radius / 100) : (shape.width * shape.height)

output circleArea int = area({ kind: 'circle', radius: 2 })
output rectArea int = area({ kind: 'rectangle', width: 3, height: 4 })
