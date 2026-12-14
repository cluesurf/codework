module PipelineOperator exposing (normalizeName, result)

import Char


capitalizeWord : String -> String
capitalizeWord word =
    case String.uncons word of
        Nothing ->
            ""

        Just ( first, rest ) ->
            String.cons (Char.toUpper first) (String.toLower rest)


normalizeName : String -> String
normalizeName raw =
    raw
        |> String.trim
        |> String.words
        |> List.map capitalizeWord
        |> String.join " "


result : String
result =
    " ada lovelace " |> normalizeName
