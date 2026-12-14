pub fun main()
  val numbers = [1, 2, 3]
  val doubled = numbers.map(fn(x) x * 2)
  val total = doubled.foldl(0, fn(acc, x) acc + x)
  println(total)
