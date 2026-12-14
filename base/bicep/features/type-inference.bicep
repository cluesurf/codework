var numbers = [1, 2, 3]
var doubled = map(numbers, n => n * 2)
var total = reduce(doubled, 0, (acc, n) => acc + n)

output sum int = total
