def addOne x
	x + 1

def square x
	x * x

const ops = [addOne, square]
let value = 3
for op of ops
	value = op(value)
console.log(value)
