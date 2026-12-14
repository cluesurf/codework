-- Inline record literals require no prior nominal struct declaration.
let formatSummary
    : { name : Text, score : Natural } -> Text
    = \(entry : { name : Text, score : Natural }) ->
        "${entry.name}: ${Natural/show entry.score}"

let summary = formatSummary { name = "Ada", score = 95 }

let _ = assert : summary === "Ada: 95"

in  { formatSummary, summary }
