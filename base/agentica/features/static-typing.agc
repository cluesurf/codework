def line_total(unit_price: Int, quantity: Int) -> Int
  unit_price * quantity
end

def main() -> Void
  total = line_total(15, 3)
  puts(total)
end
