pub fun ends-sum(xs : list<int>) : int
  match xs
    Nil -> 0
    Cons(only, Nil) -> only
    Cons(first, rest) -> first + rest.last.default(0)

pub fun main()
  println(ends-sum([10, 20, 30, 5]))
  println(ends-sum([9]))
  println(ends-sum([]))
