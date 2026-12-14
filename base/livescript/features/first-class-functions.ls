add-one = (x) -> x + 1
square = (x) -> x * x

operations = [add-one, square]
result = operations.reduce ((acc, fn) -> fn acc), 3
console.log result
