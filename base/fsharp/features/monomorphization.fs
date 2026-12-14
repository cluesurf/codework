let inline addPair (left: ^T) (right: ^T) : ^T =
    left + right

let intSum = addPair 4 7
let floatSum = addPair 1.5 3.0

printfn "%d (size %d bytes)" intSum sizeof<int32>
printfn "%.1f (size %d bytes)" floatSum sizeof<float>
