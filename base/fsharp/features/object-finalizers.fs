open System
open System.Runtime.CompilerServices

type ResourceHandle(cleanupLog: ResizeArray<string>) =
    override _.Finalize() =
        cleanupLog.Add("released")

[<MethodImpl(MethodImplOptions.NoInlining)>]
let createAndDrop (cleanupLog: ResizeArray<string>) =
    let handle = ResourceHandle(cleanupLog)
    ignore handle

let cleanupLog = ResizeArray<string>()
createAndDrop cleanupLog
GC.Collect(GC.MaxGeneration, GCCollectionMode.Forced, true)
GC.WaitForPendingFinalizers()
GC.Collect(GC.MaxGeneration, GCCollectionMode.Forced, true)
printfn "%A" (Seq.toList cleanupLog)
