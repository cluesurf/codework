module [Shape, area]

Shape : [Circle F64, Rect F64 F64]

area : Shape -> F64
area = |shape|
    when shape is
        Circle(r) -> 3.141592653589793 * r * r
        Rect(w, h) -> w * h

expect area(Rect(3.0, 4.0)) == 12.0
expect Num.abs(area(Circle(2.0)) - 12.566370614359172) < 1.0e-9
