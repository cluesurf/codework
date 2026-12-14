let comparePair (x, y) =
    match x, y with
    | a, b when a = b -> "equal"
    | a, b when a > b -> "greater"
    | _ -> "less"

printfn "%s" (comparePair (3, 3))
printfn "%s" (comparePair (5, 2))
printfn "%s" (comparePair (1, 4))
