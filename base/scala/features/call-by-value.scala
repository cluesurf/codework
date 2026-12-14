def addTenLocally(amount: Int): Int =
  var localAmount = amount
  localAmount = localAmount + 10
  localAmount

@main def run(): Unit =
  var price = 50
  val returned = addTenLocally(price)
  println(s"returned=$returned price=$price")
