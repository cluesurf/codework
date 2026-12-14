type rec intList =
  | Empty
  | Cons(int, intList)

let rec sumList = (items: intList): int =>
  switch items {
  | Empty => 0
  | Cons(head, tail) => head + sumList(tail)
  }

let sample = Cons(1, Cons(2, Cons(3, Empty)))
assert(sumList(sample) == 6)
assert(sumList(Empty) == 0)
Console.log((sumList(sample), sumList(Empty)))
