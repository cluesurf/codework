object Billing:
  sealed trait PaymentKind
  case object Card extends PaymentKind
  case object Cash extends PaymentKind

def describePayment(kind: Billing.PaymentKind): String = kind match
  case Billing.Card => "card"
  case Billing.Cash => "cash"

@main def run(): Unit =
  println(describePayment(Billing.Card))
  println(describePayment(Billing.Cash))
