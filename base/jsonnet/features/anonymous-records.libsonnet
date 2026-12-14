local formatSummary(entry) =
  entry.name + ': ' + std.toString(entry.score);

{
  summary: formatSummary({ name: 'Ada', score: 95 }),   // "Ada: 95"
}
