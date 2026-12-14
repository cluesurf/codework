pub fun repeat-times(count : int, action : (int) -> e a) : e list<a>
  var items : list<a> := Nil
  for(0, count - 1) fn(i)
    items := Cons(action(i), items)
  items.reverse

pub fun main()
  val doubled = repeat-times(3) fn(index)
    index * 2
  val empty = repeat-times(0) fn(index)
    index
  println(doubled.map(fn(x) x.show).join(", "))
  println(empty.length)
