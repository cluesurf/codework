var parseRadix = Fn.new { |digits, base|
  var value = 0
  for (ch in digits) {
    value = value * base + Num.fromString(ch)
  }
  return value
}

var hexValue = 0x2A
var binValue = parseRadix.call("101010", 2)
var octValue = parseRadix.call("52", 8)
System.print(hexValue == 42 && binValue == hexValue && octValue == hexValue)
