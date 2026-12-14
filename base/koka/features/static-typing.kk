pub fun line-total(unit-price : int, quantity : int) : int
  unit-price * quantity

pub fun main()
  val total : int = line-total(15, 3)
  println(total)
