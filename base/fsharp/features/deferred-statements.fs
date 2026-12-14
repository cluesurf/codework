open System

let defer action =
    { new IDisposable with
        member _.Dispose() = action () }

let runWithTrace () =
    let trace = ResizeArray<string>()
    let execute () =
        trace.Add("open")
        use _ = defer (fun () -> trace.Add("close"))
        trace.Add("work")
    execute ()
    Seq.toList trace

printfn "%A" (runWithTrace ())
