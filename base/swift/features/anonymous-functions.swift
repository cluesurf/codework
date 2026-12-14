func makeAdder(_ step: Int) -> (Int) -> Int {
    { value in value + step }
}

let addFive = makeAdder(5)
print(addFive(7))
