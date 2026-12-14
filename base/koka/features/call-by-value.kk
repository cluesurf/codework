pub fun add-ten-locally(amount : int) : int
  var copy := amount
  copy := copy + 10
  copy

pub fun main()
  val price = 50
  val updated = add-ten-locally(price)
  println("returned=" ++ updated.show ++ ", price=" ++ price.show)
