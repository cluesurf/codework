function normalize_name(raw::AbstractString)::String
    return raw |>
        strip |>
        split |>
        words -> join(titlecase.(words), " ")
end

result = " ada lovelace " |> normalize_name
println(result)
