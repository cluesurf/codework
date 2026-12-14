var base = 10
var addBase = Fn.new { |x| x + base }

var caller = Fn.new {
  var base = 100
  return addBase.call(5)
}

System.print(caller.call())
