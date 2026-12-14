import std/num/int32

extern add-fast(a : int32, b : int32) : int32
  c inline "(#1 + #2)"
  js inline "((#1 + #2) | 0)"

pub fun main()
  println(add-fast(7.int32, 5.int32).show)
  println(add-fast((-3).int32, 9.int32).show)
