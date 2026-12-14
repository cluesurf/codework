let naturals = Seq.initInfinite (fun index -> index + 1)

let firstEvenNaturals count =
    naturals
    |> Seq.filter (fun n -> n % 2 = 0)
    |> Seq.take count
    |> Seq.toList

printfn "%A" (firstEvenNaturals 4)
