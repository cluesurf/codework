open System

let sumMiddleSlice (items: int[]) =
    let middle = items.AsSpan(1, 3)
    let mutable total = 0
    for index = 0 to middle.Length - 1 do
        total <- total + middle[index]
    total

printfn "%d" (sumMiddleSlice [| 10; 20; 30; 40; 50 |])
