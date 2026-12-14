module call_by_value {
  pure def addTenLocally(amount: int): int = {
    val localAmount = amount + 10
    localAmount
  }

  pure def checkCallerPreserved(price: int): (int, int) = {
    val returned = addTenLocally(price)
    (returned, price)
  }

  run callByValueTest = {
    assert(checkCallerPreserved(50) == (60, 50) and checkCallerPreserved(0) == (10, 0))
  }
}
