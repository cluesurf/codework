let mutable probeCount = 0

let safeDivides divisor dividend =
    divisor <> 0 && (dividend % divisor = 0)

let probeSideEffect () =
    probeCount <- probeCount + 1
    true

printfn "%b" (safeDivides 0 10)
printfn "%b probeCount=%d" (true || probeSideEffect ()) probeCount
