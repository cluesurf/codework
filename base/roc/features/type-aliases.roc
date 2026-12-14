module [Point2D, manhattan]

Point2D : (F64, F64)

manhattan : Point2D -> F64
manhattan = |(x, y)|
    Num.abs(x) + Num.abs(y)

# Plain `(F64, F64)` tuples are interchangeable with the `Point2D` alias.
expect manhattan((3.0, 4.0)) == 7.0
