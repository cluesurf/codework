pub type IntList {
  Empty
  Cons(head: Int, tail: IntList)
}

pub fn sum_list(items: IntList) -> Int {
  case items {
    Empty -> 0
    Cons(head, tail) -> head + sum_list(tail)
  }
}

pub fn demo() -> #(Int, Int) {
  let numbers = Cons(1, Cons(2, Cons(3, Empty)))
  #(sum_list(numbers), sum_list(Empty))
}
