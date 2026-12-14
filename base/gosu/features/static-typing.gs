function lineTotal(unitPrice : int, quantity : int) : int {
  return unitPrice * quantity
}

print(lineTotal(15, 3))
// lineTotal("15", 3) // compile error: String is not assignable to int
