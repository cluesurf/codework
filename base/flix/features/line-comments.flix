// Doubles an integer without modifying the input binding.
def doubleValue(n: Int32): Int32 =
    n * 2 // Multiply the argument by two and return the product

def main(): Unit \ IO =
    println(doubleValue(6));
    println(doubleValue(-3))
