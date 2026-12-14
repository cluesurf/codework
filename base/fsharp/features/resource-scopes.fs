open System

type MockLock(log: ResizeArray<string>) =
    do log.Add("acquired")
    interface IDisposable with
        member _.Dispose() = log.Add("released")

let runScope shouldFail =
    let log = ResizeArray<string>()
    try
        use _guard = new MockLock(log)
        if shouldFail then failwith "failure"
        log.Add("work")
    with _ -> ()
    Seq.toList log

printfn "%A" (runScope false)
printfn "%A" (runScope true)
