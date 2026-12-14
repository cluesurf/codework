def add_ten_locally(amount: int) -> int:
    amount = amount + 10
    return amount


price = 50
updated = add_ten_locally(price)
print(updated, price)

zero_price = 0
print(add_ten_locally(zero_price), zero_price)
