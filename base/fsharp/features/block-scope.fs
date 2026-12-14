let blockScopeDemo () =
    let total = 10
    let innerTotal =
        let total = 25
        total
    (innerTotal, total)

printfn "%A" (blockScopeDemo ())
