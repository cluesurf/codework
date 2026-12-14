let makeAdder offset =
    fun value -> value + offset

let addSeven = makeAdder 7
let addTen = makeAdder 10

printfn "%d" (addSeven 5)
printfn "%d" (addTen 5)
