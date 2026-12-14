def sumDoubled(): Int32 =
    let numbers = List#{1, 2, 3};
    let doubled = List.map(n -> n * 2, numbers);
    List.foldLeft((acc, n) -> acc + n, 0, doubled)

def main(): Unit \ IO =
    println(sumDoubled())
