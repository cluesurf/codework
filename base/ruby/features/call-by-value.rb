def add_ten_locally(amount)
  amount = amount + 10
  amount
end

price = 50
updated = add_ten_locally(price)

puts updated
puts price
