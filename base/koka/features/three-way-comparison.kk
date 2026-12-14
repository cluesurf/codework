fun label-order(ord : order) : string
  match ord
    Lt -> "less (-1)"
    Eq -> "equal (0)"
    Gt -> "greater (1)"

pub fun main()
  println(label-order(compare(3, 7)))
  println(label-order(compare(5, 5)))
  println(label-order(compare(9, 2)))
