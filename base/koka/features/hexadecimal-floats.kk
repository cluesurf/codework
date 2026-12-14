import std/num/float64

pub fun main()
  val exact-half-plus : float64 = 0x1.8p-1
  val sixteen : float64 = 0x1.0p4
  println(exact-half-plus.show)
  println(exact-half-plus == 0.75)
  println(sixteen.show)
