int addTenLocally(int amount) {
    amount = amount + 10
    return amount
}

int price = 50
int adjusted = addTenLocally(price)

assert adjusted == 60
assert price == 50
println([adjusted, price])
