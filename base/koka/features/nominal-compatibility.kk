pub struct account
  id : int

pub struct customer
  id : int

pub fun close-account(acc : account) : string
  "closed-" ++ acc.id.show

pub fun main()
  val acc = Account(1)
  val cust = Customer(1)
  // close-account(cust) fails at compile time: expected account, got customer
  println(close-account(acc))
  println(cust.id)
