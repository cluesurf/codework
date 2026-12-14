import org.apache.tinkerpop.gremlin.tinkergraph.structure.TinkerGraph

def graph = TinkerGraph.open()
def traversalSource = graph.traversal()

def machineArm64 = traversalSource.addV('machine')
  .property('machine_id', 'm-arm64')
  .property('host', 'host-arm64')
  .property('architecture', 'aarch64')
  .property('cpu_count', 12)
  .property('operating_system', 'macos')
  .next()

def machineX64 = traversalSource.addV('machine')
  .property('machine_id', 'm-x64')
  .property('host', 'host-x64')
  .property('architecture', 'x86_64')
  .property('cpu_count', 16)
  .property('operating_system', 'linux')
  .next()

def vertices = [:]
['term', 'rust', 'typescript', 'llvm', 'node', 'c', 'libc', 'go'].each { name ->
  vertices[name] = traversalSource.addV('language').property('name', name).next()
}

traversalSource.V(vertices['term']).addE('runs_on').to(machineArm64).iterate()
traversalSource.V(vertices['rust']).addE('runs_on').to(machineArm64).iterate()
traversalSource.V(vertices['c']).addE('runs_on').to(machineArm64).iterate()
traversalSource.V(vertices['go']).addE('runs_on').to(machineX64).iterate()

[
  ['term', 'rust'],
  ['term', 'typescript'],
  ['rust', 'llvm'],
  ['typescript', 'node'],
  ['llvm', 'libc'],
  ['node', 'libc'],
  ['c', 'libc']
].each { edge ->
  traversalSource.V(vertices[edge[0]]).addE('depends_on').to(vertices[edge[1]]).iterate()
}

def scriptModule = new GroovyShell().parse(new File(args[0]))
def results = scriptModule.traverseDependenciesWithMachine(traversalSource, 'term')
results.each { entry ->
  println("${entry.source_language}\t${entry.host}\t${entry.architecture}\t${entry.target_language}\t${entry.minimum_depth}")
}
