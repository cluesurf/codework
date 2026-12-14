open System.Threading.Tasks

let sumSquaresParallel limit =
    let tasks =
        [| for index in 1 .. limit -> Task.Run(fun () -> index * index) |]
    Task.WhenAll(tasks).Result |> Array.sum

printfn "%d" (sumSquaresParallel 16)
printfn "%d" (sumSquaresParallel 4)
