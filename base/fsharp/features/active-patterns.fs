open System

let (|Int|_|) (text: string) =
    match Int32.TryParse(text) with
    | true, value -> Some value
    | false, _ -> None

let parseOrZero input =
    match input with
    | Int value -> value * 2
    | _ -> 0

printfn "%d" (parseOrZero "21")
printfn "%d" (parseOrZero "abc")
