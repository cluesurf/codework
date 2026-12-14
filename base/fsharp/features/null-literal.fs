let displayName (nickname: string) =
    match nickname with
    | null -> "guest"
    | value -> value

let nickname: string = null

printfn "%s" (displayName nickname)
printfn "%s" (displayName "Ada")
