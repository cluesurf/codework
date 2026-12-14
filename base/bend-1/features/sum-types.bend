type Shape:
  Circle { radius }
  Rectangle { width, height }

def area(shape):
  match shape:
    case Shape/Circle:
      return 3.1415927 * shape.radius * shape.radius
    case Shape/Rectangle:
      return shape.width * shape.height

def main:
  return (area(Shape/Circle { radius: 2.0 }), area(Shape/Rectangle { width: 3.0, height: 4.0 }))
