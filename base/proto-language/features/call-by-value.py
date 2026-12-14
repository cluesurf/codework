def add_ten_locally(amount: int) -> int:
    amount = amount + 10
    return amount


price = 50
updated = add_ten_locally(price)
assert updated == 60
assert price == 50
print(updated, price)
