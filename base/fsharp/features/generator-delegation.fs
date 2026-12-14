let inner () =
    seq {
        yield 1
        yield 2
    }

let allItems () =
    seq {
        yield 0
        yield! inner ()
        yield 3
    }

printfn "%A" (allItems () |> Seq.toList)
