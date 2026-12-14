def add_ten_locally(amount : Int32) : Int32
  amount = amount + 10
  amount
end

price = 50
updated = add_ten_locally(price)
puts "returned=#{updated}, caller_price=#{price}"
