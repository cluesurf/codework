open System.Threading.Tasks

let runScope failFast =
    let workerReady = TaskCompletionSource<unit>()
    let mutable slowCancelled = false

    let fastTask =
        async {
            do! workerReady.Task |> Async.AwaitTask
            if failFast then failwith "fast failure"
            return "fast-ok"
        }

    let slowWorker =
        async {
            use! _registration = Async.OnCancel(fun () -> slowCancelled <- true)
            workerReady.TrySetResult(()) |> ignore
            do! Async.Sleep 100
            return "slow-ok"
        }

    try
        Async.Parallel [ fastTask; slowWorker ] |> Async.RunSynchronously |> ignore
        $"completed (slowCancelled={slowCancelled})"
    with ex ->
        $"error: {ex.Message} (slowCancelled={slowCancelled})"

printfn "%s" (runScope true)
printfn "%s" (runScope false)
