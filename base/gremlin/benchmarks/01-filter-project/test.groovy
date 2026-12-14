import org.apache.tinkerpop.gremlin.tinkergraph.structure.TinkerGraph

def graph = TinkerGraph.open()
def traversalSource = graph.traversal()

def fixtures = [
  ['rust', '02-prime-sieve', 'pass', 12400],
  ['c', '02-prime-sieve', 'pass', 9800],
  ['go', '02-prime-sieve', 'pass', 24100],
  ['python', '02-prime-sieve', 'pass', 84200],
  ['zig', '02-prime-sieve', 'pass', 50000],
  ['ruby', '02-prime-sieve', 'fail', 15000],
  ['term', '02-prime-sieve', 'pass', 18900]
]

fixtures.each { row ->
  traversalSource.addV('benchmark_result')
    .property('language', row[0])
    .property('benchmark', row[1])
    .property('status', row[2])
    .property('median_microseconds', row[3])
    .iterate()
}

def scriptModule = new GroovyShell().parse(new File(args[0]))
def results = scriptModule.filterFastPasses(traversalSource)
results.each { entry ->
  println("${entry.language}\t${entry.benchmark}\t${entry.median_microseconds}")
}
