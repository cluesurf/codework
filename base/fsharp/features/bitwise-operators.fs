let maskA = 0b1100
let maskB = 0b1010

printfn "AND: %d" (maskA &&& maskB)
printfn "OR:  %d" (maskA ||| maskB)
printfn "XOR: %d" (maskA ^^^ maskB)
printfn "NOT: %d" ((~~~maskA) &&& 0b1111)
