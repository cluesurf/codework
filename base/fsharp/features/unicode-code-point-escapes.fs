let badge = "\u03BB \U0001F680"
let scalars = [ for rune in badge.EnumerateRunes() -> rune.Value ]

printfn "%s" badge
printfn "%A" (scalars |> List.map (sprintf "0x%04X"))
