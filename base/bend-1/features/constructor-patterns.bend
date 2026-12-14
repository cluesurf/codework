type Shape:
  Circle { r }
  Rect { w, h }

def area(shape):
  match shape:
    case Shape/Circle:
      return 3.1415927 * shape.r * shape.r
    case Shape/Rect:
      return shape.w * shape.h

def main:
  return (area(Shape/Circle { r: 2.0 }), area(Shape/Rect { w: 3.0, h: 4.0 }))
