class Steps {
  static emitTwo() {
    Fiber.yield("first")
    Fiber.yield("second")
  }
}

var coro = Fiber.new {
  Steps.emitTwo()
  return "done"
}

System.print([coro.call(), coro.call(), coro.call()])
