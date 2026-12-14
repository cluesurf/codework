open System

let parsePositive (text: string) =
    let value = Int32.Parse(text)
    if value <= 0 then
        invalidArg (nameof text) "Expected a positive integer"
    value

let safePositive text =
    try
        parsePositive text
    with
    | :? FormatException
    | :? ArgumentException -> 0

printfn "%d" (safePositive "12")
printfn "%d" (safePositive "-4")
