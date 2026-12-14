func applyTwice(fn, value)
    return call fn(call fn(value))

result = applyTwice(func(x) { return x + 3 }, 4)
see result + nl
