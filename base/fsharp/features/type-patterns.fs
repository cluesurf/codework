let describeAny (value: obj) =
    match value with
    | :? int as number -> number * 2
    | :? string as text -> text.Length
    | _ -> 0

printfn "%d" (describeAny (box 21))
printfn "%d" (describeAny (box "hello"))
printfn "%d" (describeAny (box true))
