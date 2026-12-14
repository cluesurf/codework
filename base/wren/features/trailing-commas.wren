var colors = [
  "red",
  "green",
  "blue",
]

var joinTwo = Fn.new { |first, second|
  return "%(first)-%(second)"
}

System.print(colors.count)
System.print(joinTwo.call(colors[0], colors[2]))
