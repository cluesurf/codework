let isReady = true
let hasError = false

printfn "%b" (isReady && not hasError)
printfn "%b" (not isReady || hasError)
printfn "%b" (false || (3 > 5))
printfn "%b" (typeof<bool> = isReady.GetType())
// if 1 then () // compile error: expected bool, got int
