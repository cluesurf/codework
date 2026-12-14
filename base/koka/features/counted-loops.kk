pub fun sum-squares(start : int, finish : int) : int
  var total := 0
  for(start, finish) fn(i)
    total := total + i * i
  total

pub fun main()
  println(sum-squares(1, 5))
  println(sum-squares(1, 3))
