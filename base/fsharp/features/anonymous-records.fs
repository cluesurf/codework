let formatSummary (entry: {| Name: string; Score: int |}) =
    $"{entry.Name}: {entry.Score}"

let entry = {| Name = "Ada"; Score = 95 |}
printfn "%s" (formatSummary entry)
