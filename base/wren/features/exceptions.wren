var parsePositive = Fn.new { |text|
  var n = Num.fromString(text)
  if (n == null || n <= 0) Fiber.abort("expected positive number")
  return n
}

var safeParse = Fn.new { |text|
  var worker = Fiber.new { parsePositive.call(text) }
  var result = worker.try()
  return worker.error != null ? 0 : result
}

System.print(safeParse.call("-4"))
System.print(safeParse.call("12"))
