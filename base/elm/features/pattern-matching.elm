module PatternMatching exposing (classifyScore, samples)


classifyScore : Int -> String
classifyScore score =
    case score of
        100 ->
            "perfect"

        other ->
            if other >= 80 && other <= 99 then
                "strong"

            else if other >= 60 && other <= 79 then
                "passing"

            else
                "retry"


samples : List String
samples =
    List.map classifyScore [ 100, 88, 65, 42 ]
