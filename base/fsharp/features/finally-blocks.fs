let runWithCleanup shouldFail (log: ResizeArray<string>) =
    try
        log.Add("open")
        if shouldFail then
            failwith "boom"
    finally
        log.Add("closed")

let normalLog = ResizeArray<string>()
runWithCleanup false normalLog
printfn "%A" (Seq.toList normalLog)

let failingLog = ResizeArray<string>()
try
    runWithCleanup true failingLog
with _ -> ()
printfn "%A" (Seq.toList failingLog)
