import static org.apache.tinkerpop.gremlin.process.traversal.dsl.graph.__.out

def traverseDependenciesWithMachine(traversalSource, startLanguage) {
  def machineProperties = traversalSource.V()
    .hasLabel('language')
    .has('name', startLanguage)
    .out('runs_on')
    .valueMap('host', 'architecture')
    .next()

  def host = machineProperties['host'][0]
  def architecture = machineProperties['architecture'][0]

  def paths = traversalSource.V()
    .hasLabel('language')
    .has('name', startLanguage)
    .repeat(out('depends_on').simplePath())
    .emit()
    .path()
    .by('name')
    .toList()

  def minimumDepths = [:]
  paths.each { path ->
    def targetLanguage = path.last()
    def depth = path.size() - 1
    if (!minimumDepths.containsKey(targetLanguage) || depth < minimumDepths[targetLanguage]) {
      minimumDepths[targetLanguage] = depth
    }
  }

  return minimumDepths.collect { targetLanguage, minimumDepth ->
    [
      source_language: startLanguage,
      host: host,
      architecture: architecture,
      target_language: targetLanguage,
      minimum_depth: minimumDepth
    ]
  }.sort { left, right ->
    (left.minimum_depth <=> right.minimum_depth)
      ?: (left.target_language <=> right.target_language)
  }
}
