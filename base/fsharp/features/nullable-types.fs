let findNick (id: int) : string | null =
    if id = 1 then "ada" else null

let nickLength id =
    match findNick id with
    | null -> 0
    | nick -> nick.Length

printfn "%d" (nickLength 1)
printfn "%d" (nickLength 9)
