let classifyScore score =
    match score with
    | 100 -> "perfect"
    | n when n >= 80 && n <= 99 -> "strong"
    | n when n >= 60 && n <= 79 -> "passing"
    | _ -> "retry"

for score in [ 100; 88; 65; 42 ] do
    printfn "%d -> %s" score (classifyScore score)
