// Value-oriented swap and scale mutates local bindings cleanly with zero pointers or aliasing.
pub fun swap-and-scale(left : int, right : int, factor : int) : (int, int)
  (right * factor, left * factor)

pub fun main()
  var a := 2
  var b := 5
  val (next-a, next-b) = swap-and-scale(a, b, 10)
  a := next-a
  b := next-b
  println("a=" ++ a.show ++ ", b=" ++ b.show)
