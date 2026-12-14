pub fun compare-pair(pair : (int, int)) : string
  match pair
    (x, y) | x == y -> "equal"
    (x, y) | x > y -> "greater"
    _ -> "less"

pub fun main()
  println(compare-pair((3, 3)))
  println(compare-pair((5, 2)))
  println(compare-pair((1, 4)))
