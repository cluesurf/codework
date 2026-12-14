let isWeekend day =
    match day with
    | "Sat" | "Sun" -> true
    | _ -> false

printfn "%b" (isWeekend "Sat")
printfn "%b" (isWeekend "Sun")
printfn "%b" (isWeekend "Mon")
