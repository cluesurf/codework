import std/num/int32

pub fun main()
  val left = 3.int32.shl(2)
  val arith-right = (-16).int32.sar(2)
  val logic-right = (-16).int32.shr(2)
  println("shl=" ++ left.show)
  println("sar=" ++ arith-right.show)
  println("shr=" ++ logic-right.show)
