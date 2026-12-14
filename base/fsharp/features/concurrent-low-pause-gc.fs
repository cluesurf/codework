open System
open System.Runtime
open System.Threading
open System.Threading.Tasks

type Session(id: int) =
    member _.Id = id

let runWorkload () =
    let mutable ticks = 0
    use cts = new CancellationTokenSource()
    let worker =
        Task.Run(fun () ->
            while not cts.IsCancellationRequested do
                Interlocked.Increment(&ticks) |> ignore)

    let mutable lastId = 0
    for index = 1 to 100_000 do
        let session = Session(index)
        lastId <- session.Id

    cts.Cancel()
    worker.Wait()
    printfn "mode=%A lastId=%d workerTicks=%d" GCSettings.LatencyMode lastId ticks

runWorkload ()
