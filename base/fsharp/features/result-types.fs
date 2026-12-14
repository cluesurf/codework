open System

let parsePort (text: string) : Result<int, string> =
    match Int32.TryParse(text) with
    | false, _ -> Error "invalid port"
    | true, port when port >= 1 && port <= 65535 -> Ok port
    | true, _ -> Error "out of range"

for raw in [ "8080"; "0"; "abc" ] do
    printfn "%s -> %A" raw (parsePort raw)
