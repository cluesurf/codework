module [normalize_name]

# Pure modules have no platform import and zero primitives for clocks, files, or env.
to_ascii_lower : Str -> Str
to_ascii_lower = |text|
    text
    |> Str.to_utf8
    |> List.map(|b| if b >= 'A' && b <= 'Z' then b + 32 else b)
    |> Str.from_utf8
    |> Result.with_default(text)

normalize_name : Str -> Str
normalize_name = |raw|
    raw
    |> Str.trim
    |> to_ascii_lower

expect normalize_name(" Ada ") == "ada"
