addTenLocally(amount: int): int {
    amount = amount + 10;
    return amount;
}

checkPrice(): (int, int) {
    price := 50;
    updated := addTenLocally(price);
    return (updated, price); # (60, 50)
}
