// Scalar arguments are passed by value so local updates do not leak
def add_ten_locally(amount: int) -> int:
    amount = amount + 10
    return amount

var price = 50
let updated = add_ten_locally(price)
assert updated == 60 and price == 50
print([updated, price])
