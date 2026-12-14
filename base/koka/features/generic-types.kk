pub fun first-or-default(items : list<a>, fallback : a) : a
  match items
    Cons(head, _) -> head
    Nil -> fallback

pub fun main()
  println(first-or-default([10, 20], 0))
  println(first-or-default([], "none"))
