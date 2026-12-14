var worker = Fiber.new {
  Fiber.yield("step1")
  Fiber.yield("step2")
}

var first = worker.call()
var second = worker.call()
System.print([first, second])
