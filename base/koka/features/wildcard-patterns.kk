pub fun middle(triple : (a, b, c)) : b
  match triple
    (_, y, _) -> y

pub fun main()
  println(middle((1, 42, 9)))
  println(middle(("a", "b", "c")))
