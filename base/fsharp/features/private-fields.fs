type SecretCounter() =
    let mutable count = 0
    member _.Next() =
        count <- count + 1
        count

let counter = SecretCounter()
printfn "%d" (counter.Next())
printfn "%d" (counter.Next())
// counter.count // compile error: private field is inaccessible outside SecretCounter
