proc lineTotal(unitPrice: int, quantity: int): int =
  unitPrice * quantity

echo lineTotal(15, 3)
# lineTotal("15", 3) is rejected at compile time.
