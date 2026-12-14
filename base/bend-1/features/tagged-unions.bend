type Shape:
  Circle { radius }
  Rect { width, height }

def area(shape):
  match shape:
    case Shape/Circle:
      return 3.1415927 * shape.radius * shape.radius
    case Shape/Rect:
      return shape.width * shape.height

def main:
  return (area(Shape/Circle { radius: 2.0 }), area(Shape/Rect { width: 3.0, height: 4.0 }))
