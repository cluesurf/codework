[<Literal>]
let MaxRetries = 3

let totalAttempts extra = MaxRetries + extra

printfn "%d" (totalAttempts 2)
