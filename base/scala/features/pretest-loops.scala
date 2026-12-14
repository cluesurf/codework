def halvings(start: Int): Int =
  var n = start
  var steps = 0
  while n > 1 do
    n /= 2
    steps += 1
  steps

@main def run(): Unit =
  println(halvings(16))
  println(halvings(1))
