add_ten_locally = (amount) ->
  amount = amount + 10
  amount

price = 50
updated = add_ten_locally price
print updated, price
