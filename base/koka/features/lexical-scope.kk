val base = 10

pub fun add-base(x : int) : int
  x + base

pub fun caller() : int
  val base = 100
  val ignored = base
  add-base(5)

pub fun main()
  println(caller())
