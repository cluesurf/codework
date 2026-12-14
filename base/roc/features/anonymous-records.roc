module [format_summary]

# Structural anonymous record needs no prior nominal type declaration.
format_summary : { name : Str, score : I64 } -> Str
format_summary = |entry|
    "$(entry.name): $(Num.to_str(entry.score))"

expect format_summary({ name: "Ada", score: 95 }) == "Ada: 95"
