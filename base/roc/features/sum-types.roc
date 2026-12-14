module [Shape, area]

Shape : [Circle F64, Rectangle F64 F64]

area : Shape -> F64
area = |shape|
    when shape is
        Circle(radius) -> 3.141592653589793 * radius * radius
        Rectangle(width, height) -> width * height

expect Num.abs(area(Circle(2.0)) - 12.566370614359172) < 1.0e-9
expect area(Rectangle(3.0, 4.0)) == 12.0
