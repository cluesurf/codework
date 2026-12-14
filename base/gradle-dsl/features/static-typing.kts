fun lineTotal(unitPrice: Int, quantity: Int): Int = unitPrice * quantity

val total: Int = lineTotal(15, 3)
// lineTotal("15", 3) // compile-time error: argument type mismatch

println(total)
