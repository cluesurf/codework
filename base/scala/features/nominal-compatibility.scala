case class Account(id: Int)
case class Customer(id: Int)

def closeAccount(account: Account): String =
  s"closed-${account.id}"

@main def run(): Unit =
  println(closeAccount(Account(1)))
  // Compile error: Found Customer, Required Account
  // closeAccount(Customer(1))
