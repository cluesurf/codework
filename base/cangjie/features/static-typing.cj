func lineTotal(unitPrice: Int64, quantity: Int64): Int64 {
    return unitPrice * quantity
}

main() {
    let total: Int64 = lineTotal(15, 3)
    // let invalid = lineTotal("15", 3) // compile error: type mismatch
    println(total)
}
