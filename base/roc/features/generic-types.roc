module [first_or_default]

first_or_default : List a, a -> a
first_or_default = |items, fallback|
    Result.with_default(List.first(items), fallback)

expect first_or_default([10, 20], 0) == 10
expect first_or_default([], "none") == "none"
