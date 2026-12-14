var makeRunningTotal = Fn.new { |start|
  return Fiber.new {
    var total = start
    while (true) {
      var delta = Fiber.yield(total)
      total = total + delta
    }
  }
}

var gen = makeRunningTotal.call(10)
System.print(gen.call())
System.print(gen.call(5))
System.print(gen.call(3))
