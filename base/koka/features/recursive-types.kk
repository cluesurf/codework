pub type int-list
  Empty
  Cons(head : int, tail : int-list)

pub fun sum-list(xs : int-list) : int
  match xs
    Empty -> 0
    Cons(head, tail) -> head + sum-list(tail)

pub fun main()
  val values = Cons(1, Cons(2, Cons(3, Empty)))
  println(sum-list(values))
  println(sum-list(Empty))
