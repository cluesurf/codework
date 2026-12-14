// Structurally recursive functions without `div` are verified total by Koka's termination checker.
pub fun list-length(xs : list<a>) : total int
  match xs
    Nil -> 0
    Cons(_, rest) -> 1 + list-length(rest)

pub fun main()
  println(list-length([1, 2, 3]))
