import "array"

formatSummary = (entry) => "${entry.name}: ${string(v: entry.score)}"

result = formatSummary(entry: { name: "Ada", score: 95 })

array.from(rows: [{ summary: result }]) |> yield(name: "summary")
