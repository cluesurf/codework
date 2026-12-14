func addTenLocally(amount) {
    amount = amount + 10
    return amount
}

price = 50
updated = addTenLocally(price)
print([updated, price])
