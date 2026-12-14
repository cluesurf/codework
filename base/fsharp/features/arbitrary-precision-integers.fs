let rec factorial (n: bigint) =
    if n <= 1I then 1I else n * factorial (n - 1I)

let power = pown 2I 100
let fact30 = factorial 30I

printfn "%O" power
printfn "%O" fact30
