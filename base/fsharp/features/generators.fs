let fibonacci () =
    let rec loop current next =
        seq {
            yield current
            yield! loop next (current + next)
        }
    loop 0 1

printfn "%A" (fibonacci () |> Seq.take 6 |> Seq.toList)
