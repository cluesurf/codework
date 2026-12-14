open System.Collections

let list = ArrayList()
list.Add("alpha") |> ignore
list.Add("beta") |> ignore

printfn "%d" list.Count
