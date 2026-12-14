formatSummary = lambda entry: {str:any} -> str {
    "${entry.name}: ${entry.score}"
}

summary = formatSummary({ name = "Ada", score = 95 })
assert summary == "Ada: 95"
