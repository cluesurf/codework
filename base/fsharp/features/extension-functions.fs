open System

type String with
    member this.Words() =
        this.Split(' ', StringSplitOptions.RemoveEmptyEntries) |> Array.toList

printfn "%A" ("alpha beta gamma".Words())
