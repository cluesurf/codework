open System

let parseOrDefault (text: string) fallback =
    try
        Int32.Parse(text)
    with :? FormatException ->
        fallback

printfn "%d" (parseOrDefault "42" 0)
printfn "%d" (parseOrDefault "bad" 0)
