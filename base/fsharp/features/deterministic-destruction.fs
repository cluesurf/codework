open System

type ScopeGuard(name: string, log: ResizeArray<string>) =
    interface IDisposable with
        member _.Dispose() = log.Add($"drop:{name}")

let runNested () =
    let log = ResizeArray<string>()
    let runOuter () =
        use _outer = new ScopeGuard("outer", log)
        let runInner () =
            use _inner = new ScopeGuard("inner", log)
            ()
        runInner ()
    runOuter ()
    Seq.toList log

printfn "%A" (runNested ())
