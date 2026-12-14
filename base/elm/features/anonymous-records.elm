module AnonymousRecords exposing (formatSummary, sample)


formatSummary : { name : String, score : Int } -> String
formatSummary entry =
    entry.name ++ ": " ++ String.fromInt entry.score


sample : String
sample =
    formatSummary { name = "Ada", score = 95 }
