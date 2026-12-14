func applyTwice(operation, value) {
    return operation(operation(value))
}

result = applyTwice(fn(x) -> x + 3, 4)
print(result)
