sealed trait Payment
case class Cash(amount: Int) extends Payment
case class Card(amount: Int, lastFour: String) extends Payment

def fee(payment: Payment): Int = payment match
  case Cash(_) => 0
  case Card(amount, _) => amount * 3 / 100

@main def run(): Unit =
  println(fee(Cash(100)))
  println(fee(Card(100, "4242")))
