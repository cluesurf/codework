import std/num/int32

pub fun main()
  val mask-a = 0b1100.int32
  val mask-b = 0b1010.int32
  val bit-and = and(mask-a, mask-b)
  val bit-or = or(mask-a, mask-b)
  val bit-xor = xor(mask-a, mask-b)
  val bit-not-4 = and(not(mask-a), 0b1111.int32)
  println("and=" ++ bit-and.show ++ " or=" ++ bit-or.show)
  println("xor=" ++ bit-xor.show ++ " not=" ++ bit-not-4.show)
