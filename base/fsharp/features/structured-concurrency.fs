let scopedSum () =
    async {
        let first = async { return 2 * 21 }
        let second = async { return 1 + 1 }
        let! results = Async.Parallel [ first; second ]
        return Array.sum results
    }

printfn "%d" (scopedSum () |> Async.RunSynchronously)
