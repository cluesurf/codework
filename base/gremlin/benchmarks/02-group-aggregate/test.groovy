import org.apache.tinkerpop.gremlin.tinkergraph.structure.TinkerGraph

def graph = TinkerGraph.open()
def traversalSource = graph.traversal()

def fixtures = [
  ['rust', '02-prime-sieve', 'pass', 10000],
  ['rust', '04-word-frequency', 'pass', 20000],
  ['rust', '05-matrix-multiplication', 'pass', 30000],
  ['c', '02-prime-sieve', 'pass', 8000],
  ['c', '04-word-frequency', 'pass', 16000],
  ['go', '02-prime-sieve', 'pass', 15000],
  ['go', '04-word-frequency', 'pass', 25000],
  ['go', '05-matrix-multiplication', 'fail', 5000],
  ['python', '02-prime-sieve', 'pass', 60000],
  ['python', '04-word-frequency', 'pass', 90000],
  ['python', '05-matrix-multiplication', 'pass', 120000]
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
def results = scriptModule.groupPassingByLanguage(traversalSource)
results.each { entry ->
  println("${entry.language}\t${entry.pass_count}\t${entry.average_microseconds}\t${entry.median_microseconds}")
}
