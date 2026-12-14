func makeAdder(_ offset: Int) -> (Int) -> Int {
    let savedOffset = offset
    return { value in
        value + savedOffset
    }
}

let addSeven = makeAdder(7)
let addTen = makeAdder(10)
print(addSeven(5))
print(addTen(5))
