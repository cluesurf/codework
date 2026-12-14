schema Circle:
    kind: "circle" = "circle"
    radius: float

schema Rectangle:
    kind: "rectangle" = "rectangle"
    width: float
    height: float

type Shape = Circle | Rectangle

area = lambda shape: Shape -> float {
    3.141592653589793 * shape.radius * shape.radius if shape.kind == "circle" else shape.width * shape.height
}

assert abs(area(Circle { radius = 2.0 }) - 12.566370614359172) < 1e-9
assert area(Rectangle { width = 3.0, height = 4.0 }) == 12.0
