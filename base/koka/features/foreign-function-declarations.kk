import std/num/int32

extern c-abs(value : int32) : int32
  c inline "abs(#1)"

pub fun main()
  println(c-abs((-42).int32).show)
  println(c-abs(17.int32).show)
