module [add_ten_locally, check_price]

add_ten_locally : I64 -> I64
add_ten_locally = |amount|
    updated = amount + 10
    updated

# Arguments are passed by value; caller `price` stays untouched.
check_price : I64 -> (I64, I64)
check_price = |price|
    result = add_ten_locally(price)
    (result, price)

expect check_price(50) == (60, 50)
expect check_price(0) == (10, 0)
