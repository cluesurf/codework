let doubleParsed () =
    let value = "42"
    let value = int value
    let value = value * 2
    value

printfn "%d" (doubleParsed ())
