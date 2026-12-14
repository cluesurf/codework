def comparePair(x: Int32, y: Int32): String =
    match (x, y) {
        case (a, b) if a == b => "equal"
        case (a, b) if a > b  => "greater"
        case _                => "less"
    }

def main(): Unit \ IO =
    println(comparePair(3, 3));
    println(comparePair(5, 2));
    println(comparePair(1, 4))
