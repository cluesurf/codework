access(all) fun lineTotal(_ unitPrice: Int, _ quantity: Int): Int {
    return unitPrice * quantity
}

access(all) fun main(): Int {
    let total: Int = lineTotal(15, 3)
    // Passing a mismatched type like lineTotal("15", 3) fails static checking.
    return total
}
