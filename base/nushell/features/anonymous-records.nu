def format-summary [entry: record<name: string, score: int>]: nothing -> string {
  $"($entry.name): ($entry.score)"
}

let summary = (format-summary { name: "Ada", score: 95 })
print $summary
