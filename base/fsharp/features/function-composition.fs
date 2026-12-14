let increment x = x + 1
let square x = x * x

let squareAfterIncrement = square << increment

printfn "%d" (squareAfterIncrement 4)
