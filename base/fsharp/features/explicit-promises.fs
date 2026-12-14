let mutable runCount = 0

let deferredTotal =
    lazy (
        runCount <- runCount + 1
        7 * 6
    )

printfn "before force: runCount=%d" runCount
let first = deferredTotal.Force()
printfn "first force: %d, runCount=%d" first runCount
let second = deferredTotal.Force()
printfn "second force: %d, runCount=%d" second runCount
