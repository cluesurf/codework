let filterByType<'T> (items: obj list) : 'T list =
    items
    |> List.choose (fun item ->
        match item with
        | :? 'T as matched -> Some matched
        | _ -> None)

let mixed: obj list = [ box 1; box "red"; box 2; box "blue" ]
printfn "%A" (filterByType<string> mixed)
printfn "%A" (filterByType<int> mixed)
