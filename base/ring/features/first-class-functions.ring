ops = [
    func(x) { return x + 1 },
    func(x) { return x * x }
]

value = 3
for fn in ops
    value = call fn(value)
next
see value + nl
