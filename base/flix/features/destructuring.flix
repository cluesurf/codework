enum Point(Int32, Int32)

def main(): Unit \ IO =
    let Point.Point(x, y) = Point.Point(3, 4);
    let (name, score) = ("Ada", 42);
    println((x, y));
    println((name, score))
