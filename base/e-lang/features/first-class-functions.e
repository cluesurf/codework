def addOne(x :int) :int { return x + 1 }
def square(x :int) :int { return x * x }

def ops := [addOne, square]
var value := 3
for op in ops {
    value := op(value)
}
println(value)
