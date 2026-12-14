var probeCount = 0
var probeSideEffect = Fn.new {
  probeCount = probeCount + 1
  return true
}
var safeDivides = Fn.new { |divisor, dividend|
  return divisor != 0 && (dividend % divisor == 0)
}

var divided = safeDivides.call(0, 10)
var skipped = true || probeSideEffect.call()
System.print("divided=%(divided) skipped=%(skipped) probeCount=%(probeCount)")
