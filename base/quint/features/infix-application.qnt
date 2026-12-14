module infix_application {
  pure def divides(a: int, b: int): bool =
    b % a == 0

  // Quint applies named operators in receiver-first infix dot position
  // alongside built-in infix operators like %, ==, and, and or.
  pure val threeDividesTwelve: bool = 3.divides(12)
  pure val fiveDividesTwelve: bool = 5.divides(12)

  run infixTest = {
    assert(threeDividesTwelve and not(fiveDividesTwelve))
  }
}
