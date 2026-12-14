module [find_city, city_or_unknown]

# Roc has no null; absent values use `Result` so callers must handle missing cases.
find_city : Str -> Result Str [NotFound]
find_city = |code|
    when code is
        "BKY" -> Ok("Berkeley")
        _ -> Err(NotFound)

city_or_unknown : Str -> Str
city_or_unknown = |code|
    Result.with_default(find_city(code), "unknown")

expect city_or_unknown("BKY") == "Berkeley"
expect city_or_unknown("ZZZ") == "unknown"
