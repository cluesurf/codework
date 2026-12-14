def lineTotal(unitPrice: Int32, quantity: Int32): Int32 =
    unitPrice * quantity

def main(): Unit \ IO =
    println(lineTotal(15, 3))
    // Calling lineTotal("15", 3) is rejected statically before execution.
