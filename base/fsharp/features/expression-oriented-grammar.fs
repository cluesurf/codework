let parity n =
    let label = if n % 2 = 0 then "even" else "odd"
    label

printfn "%s" (parity 4)
printfn "%s" (parity 7)
