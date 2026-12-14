export function formatSummary(entry: { name: string; score: number }): string {
  return `${entry.name}: ${entry.score}`
}

const summary = formatSummary({ name: 'Ada', score: 95 })
console.log(summary)
