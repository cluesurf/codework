func formatSummary(entry { name: string, score: int }) string =>
  '${entry.name}: ${entry.score}'

output summary string = formatSummary({ name: 'Ada', score: 95 })
