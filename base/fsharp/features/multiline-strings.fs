open System

let address =
    "Line 1
Line 2"

let lines = address.Split([| "\r\n"; "\n" |], StringSplitOptions.None)
printfn "%d" lines.Length
