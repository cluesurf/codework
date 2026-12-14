import std/math

type
  ShapeKind = enum
    skCircle, skRectangle
  Shape = object
    case kind: ShapeKind
    of skCircle:
      radius: float
    of skRectangle:
      width, height: float

proc area(shape: Shape): float =
  case shape.kind
  of skCircle: PI * shape.radius * shape.radius
  of skRectangle: shape.width * shape.height

echo area(Shape(kind: skCircle, radius: 2.0))
echo area(Shape(kind: skRectangle, width: 3.0, height: 4.0))
