func applyToTen(_ transform: (Int) -> Int) -> Int {
    transform(10)
}

let incremented = applyToTen { x in x + 1 }
let doubled = applyToTen { x in x * 2 }
print(incremented)
print(doubled)
