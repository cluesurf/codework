AddTenLocally(var amount: int): int {
    amount = amount + 10
    return amount
}

export Main(sys: &System): WriteError!void {
    price := 50
    updated := AddTenLocally(price)
    try sys.Print("updated={updated} price={price}\n", (updated, price))
}
