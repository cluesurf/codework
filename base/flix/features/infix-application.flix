def divides(a: Int32, b: Int32): Bool =
    Int32.modulo(b, a) == 0

def main(): Unit \ IO =
    println(3 `divides` 12);
    println(5 `divides` 12)
