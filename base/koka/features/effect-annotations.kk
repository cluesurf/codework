effect div-zero
  final ctl raise-div-zero(message : string) : a

pub fun divide-safe(a : int, b : int) : div-zero int
  if b == 0 then raise-div-zero("division by zero")
  else a / b

pub fun add-exact(a : int, b : int) : total int
  a + b

pub fun main()
  // Calling divide-safe inside a `total` function without handling div-zero is a compile error.
  val quotient =
    with final ctl raise-div-zero(_) 0
    divide-safe(10, 2)
  println(quotient)
  println(add-exact(3, 4))
