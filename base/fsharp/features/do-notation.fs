open System

type OptionBuilder() =
    member _.Bind(value, next) = Option.bind next value
    member _.Return(value) = Some value

let option = OptionBuilder()

let parseInt (text: string) =
    match Int32.TryParse(text) with
    | true, value -> Some value
    | false, _ -> None

let addParsed left right =
    option {
        let! x = parseInt left
        let! y = parseInt right
        return x + y
    }

printfn "%A" (addParsed "12" "30")
printfn "%A" (addParsed "12" "bad")
