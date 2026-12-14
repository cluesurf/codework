var circleArea = Fn.new { |radius|
  return 3.141592653589793 * radius * radius
}

var area = circleArea.call(2.5)
var posInf = 1.0 / 0.0
var nanVal = 0.0 / 0.0
System.print("area=%(area) inf=%(posInf) nanSelfEq=%(nanVal == nanVal)")
