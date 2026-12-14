var makeAdder = Fn.new { |step|
  return Fn.new { |x| x + step }
}

var addFive = makeAdder.call(5)
System.print(addFive.call(7))
