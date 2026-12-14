addOne = (n) -> n + 1
square = (n) -> n * n
ops = [addOne, square]

result = 3
result = fn result for fn in ops
console.log result
