pub fun halvings(n : int) : div int
  var current := n
  var count := 0
  while { current > 1 }
    current := current / 2
    count := count + 1
  count

pub fun main()
  println(halvings(16))
  println(halvings(1))
