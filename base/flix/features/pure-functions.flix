// Functions without an effect clause are statically checked as pure.
// Calling `println` or mutating outside a local region inside `squareSum` fails compilation.
def squareSum(a: Int32, b: Int32): Int32 =
    a * a + b * b

def main(): Unit \ IO =
    println(squareSum(3, 4))
