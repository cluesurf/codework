import std/math

type
  ShapeTag = enum
    stCircle, stRect
  Shape = object
    case tag: ShapeTag
    of stCircle:
      radius: float64
    of stRect:
      width, height: float64

proc area(shape: Shape): float64 =
  case shape.tag
  of stCircle: PI * shape.radius * shape.radius
  of stRect: shape.width * shape.height

echo area(Shape(tag: stCircle, radius: 2.0))
echo area(Shape(tag: stRect, width: 3.0, height: 4.0))
