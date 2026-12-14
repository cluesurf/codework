open System
open System.Runtime.CompilerServices

let inspectSlice () =
    let data = [| 10; 20; 30; 40; 50 |]
    let middle = data.AsSpan(1, 3)

    let mutable total = 0
    for index = 0 to middle.Length - 1 do
        total <- total + middle[index]

    let sameAddress = Unsafe.AreSame(&middle[0], &data[1])
    (total, sameAddress)

let sum, sameAddress = inspectSlice ()
printfn "sum=%d sameAddress=%b" sum sameAddress
