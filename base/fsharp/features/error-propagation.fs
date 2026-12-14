open System

let parsePort (raw: string) : Result<int, string> =
    match Int32.TryParse(raw) with
    | true, port -> Ok port
    | false, _ -> Error "invalid port"

let checkPrivileged port =
    if port < 1024 then Error "privileged port"
    else Ok port

let openPort raw =
    parsePort raw |> Result.bind checkPrivileged

printfn "%A" (openPort "8080")
printfn "%A" (openPort "80")
