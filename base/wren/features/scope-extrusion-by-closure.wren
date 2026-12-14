var makeAdder = Fn.new { |offset|
  var captured = offset
  return Fn.new { |value| value + captured }
}

var addTen = makeAdder.call(10)
System.print(addTen.call(5))
