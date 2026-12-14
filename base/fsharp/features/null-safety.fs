let findCity code =
    match code with
    | "BKY" -> Some "Berkeley"
    | _ -> None

let cityOrUnknown code =
    findCity code |> Option.defaultValue "unknown"

printfn "%s" (cityOrUnknown "BKY")
printfn "%s" (cityOrUnknown "ZZZ")
