func addOne(x) {
    return x + 1
}

func square(x) {
    return x * x
}

ops = [addOne, square]
value = 3
index = 1
while index <= len(ops) {
    value = ops[index](value)
    index = index + 1
}
print(value)
