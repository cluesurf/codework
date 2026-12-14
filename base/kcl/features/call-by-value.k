addTenLocally = lambda amount: int -> int {
    _updated = amount + 10
    _updated
}

price: int = 50
raisedPrice: int = addTenLocally(price)
assert raisedPrice == 60
assert price == 50

zeroPrice: int = 0
assert addTenLocally(zeroPrice) == 10
assert zeroPrice == 0
