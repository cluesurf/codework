module [normalize_name]

capitalize : Str -> Str
capitalize = |word|
    when Str.to_utf8(word) is
        [first, .. as rest] ->
            upper = if first >= 'a' && first <= 'z' then first - 32 else first
            Result.with_default(Str.from_utf8(List.prepend(rest, upper)), word)

        [] -> ""

normalize_name : Str -> Str
normalize_name = |raw|
    raw
    |> Str.trim
    |> Str.split_on(" ")
    |> List.keep_if(|word| !Str.is_empty(word))
    |> List.map(capitalize)
    |> Str.join_with(" ")

expect (" ada lovelace " |> normalize_name) == "Ada Lovelace"
