fn add_ten_locally(var amount: Int) -> Int:
    amount = amount + 10
    return amount


fn main():
    var price = 50
    var updated = add_ten_locally(price)
    print(updated, price)
    var zero_price = 0
    print(add_ten_locally(zero_price), zero_price)
