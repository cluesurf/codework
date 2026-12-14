func lineTotal(unitPrice: Int, quantity: Int) -> Int {
    unitPrice * quantity
}

let total: Int = lineTotal(unitPrice: 15, quantity: 3)
print(total)
