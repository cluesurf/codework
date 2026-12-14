let halvings n =
    let mutable current = n
    let mutable steps = 0
    while current > 1 do
        current <- current / 2
        steps <- steps + 1
    steps

printfn "%d" (halvings 16)
printfn "%d" (halvings 1)
