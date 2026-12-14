var addOne = Fn.new { |x| x + 1 }
var square = Fn.new { |x| x * x }

var ops = [addOne, square]
var value = 3
for (op in ops) {
  value = op.call(value)
}
System.print(value)
