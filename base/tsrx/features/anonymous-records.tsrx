export function formatSummary(entry: { name: string; score: number }): string {
  return `${entry.name}: ${entry.score}`
}

console.log(formatSummary({ name: 'Ada', score: 95 }))
