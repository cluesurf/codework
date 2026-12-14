let makeAdder step = fun value -> value + step

let addFive = makeAdder 5
printfn "%d" (addFive 7)
