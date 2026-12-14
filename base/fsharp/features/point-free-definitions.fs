let square x = x * x
let sumOfSquares = List.map square >> List.sum

printfn "%d" (sumOfSquares [ 1; 2; 3; 4 ])
printfn "%d" (sumOfSquares [ 3; 4 ])
