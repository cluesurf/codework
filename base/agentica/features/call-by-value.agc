def add_ten_locally(amount: Int) -> Int
  amount = amount + 10
  amount
end

def main() -> Void
  price = 50
  adjusted = add_ten_locally(price)
  puts("adjusted=#{adjusted}, price=#{price}")
end
