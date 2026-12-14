import static org.apache.tinkerpop.gremlin.process.traversal.dsl.graph.__.values

def groupPassingByLanguage(traversalSource) {
  def grouped = traversalSource.V()
    .hasLabel('benchmark_result')
    .has('status', 'pass')
    .group()
      .by('language')
      .by(values('median_microseconds').order().fold())
    .next()

  return grouped.collect { language, durations ->
    def count = durations.size()
    def average = durations.sum() / (double) count
    def middle = count.intdiv(2)
    def median = (count % 2 == 1)
      ? (double) durations[middle]
      : (durations[middle - 1] + durations[middle]) / 2.0d
    [
      language: language,
      pass_count: count,
      average_microseconds: average,
      median_microseconds: median
    ]
  }.sort { left, right ->
    (left.average_microseconds <=> right.average_microseconds)
      ?: (left.language <=> right.language)
  }
}
