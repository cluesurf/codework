@sealed()
type Point2D = {
  x: int
  y: int
}

func sumPoint(p Point2D) int => p.x + p.y

var point Point2D = { x: 3, y: 4 }
output sum int = sumPoint(point)
