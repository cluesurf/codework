var halvings = Fn.new { |n|
  var steps = 0
  while (n > 1) {
    n = (n / 2).floor
    steps = steps + 1
  }
  return steps
}

System.print(halvings.call(1))
System.print(halvings.call(16))
