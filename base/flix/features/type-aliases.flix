type alias Point2D = (Float64, Float64)

def manhattan(p: Point2D): Float64 =
    let (x, y) = p;
    Float64.abs(x) + Float64.abs(y)

def main(): Unit \ IO =
    println(manhattan((3.0, 4.0)))
