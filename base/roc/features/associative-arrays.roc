module [updated_scores]

updated_scores : Dict Str I64
updated_scores =
    Dict.empty({})
    |> Dict.insert("ada", 95)
    |> Dict.insert("lin", 88)
    |> Dict.insert("sam", 91)
    |> Dict.insert("lin", 92)

expect Dict.get(updated_scores, "lin") == Ok(92)
expect Dict.get(updated_scores, "ada") == Ok(95)
