func formatTotal(_ price: Int, _ tax: Int) -> Int {
    let subtotal = price
    let total = subtotal + tax
    return total
}

print(formatTotal(100, 8))
print(formatTotal(25, 0))
