open System.Threading

let threadedSum (left: int list) (right: int list) =
    let results = Array.zeroCreate<int> 2
    let first = Thread(fun () -> results[0] <- List.sum left)
    let second = Thread(fun () -> results[1] <- List.sum right)
    first.Start()
    second.Start()
    first.Join()
    second.Join()
    results[0] + results[1]

printfn "%d" (threadedSum [ 1; 2; 3 ] [ 4; 5; 6 ])
