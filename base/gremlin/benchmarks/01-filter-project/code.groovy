import static org.apache.tinkerpop.gremlin.process.traversal.Order.asc
import static org.apache.tinkerpop.gremlin.process.traversal.P.lt

def filterFastPasses(traversalSource) {
  return traversalSource.V()
    .hasLabel('benchmark_result')
    .has('status', 'pass')
    .has('median_microseconds', lt(50000))
    .order()
      .by('median_microseconds', asc)
      .by('language', asc)
      .by('benchmark', asc)
    .project('language', 'benchmark', 'median_microseconds')
      .by('language')
      .by('benchmark')
      .by('median_microseconds')
    .toList()
}
