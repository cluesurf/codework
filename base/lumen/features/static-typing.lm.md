cell lineTotal(unitPrice: Int, quantity: Int) -> Int
  return unitPrice * quantity
end

cell main() -> Int
  let total: Int = lineTotal(15, 3)
  return total
end
