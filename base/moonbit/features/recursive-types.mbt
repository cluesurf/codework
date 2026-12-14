enum IntList {
  Empty
  Cons(Int, IntList)
}

fn sum_list(list : IntList) -> Int {
  match list {
    Empty => 0
    Cons(head, tail) => head + sum_list(tail)
  }
}

fn main {
  let sample = Cons(1, Cons(2, Cons(3, Empty)))
  println("\{sum_list(sample)} \{sum_list(Empty)}")
}
