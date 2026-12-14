module params

pub def addTenLocally(mut amount: int) -> int {
    amount = amount + 10
    return amount
}

test "call by value keeps caller variable intact" {
    let price = 50
    let updated = addTenLocally(price)
    assert updated == 60
    assert price == 50
}
