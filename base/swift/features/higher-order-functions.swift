func applyTwice(_ fn: (Int) -> Int, _ value: Int) -> Int {
    fn(fn(value))
}

let result = applyTwice({ $0 + 3 }, 4)
print(result)
