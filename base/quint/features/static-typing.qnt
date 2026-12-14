module static_typing {
  pure def lineTotal(unitPrice: int, quantity: int): int =
    unitPrice * quantity

  run staticTypingTest = assert(lineTotal(15, 3) == 45)
}
