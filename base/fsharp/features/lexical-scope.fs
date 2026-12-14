let baseValue = 10

let addBase x = x + baseValue

let callWithLocalShadow () =
    let baseValue = 100
    ignore baseValue
    addBase 5

printfn "%d" (callWithLocalShadow ())
