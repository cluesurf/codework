def graph = TinkerGraph.open()
def g = graph.traversal()
g.addV('person').property('name', 'Ada').property('email', 'ada@example.com').iterate()
g.addV('person').property('name', 'Ben').iterate()

def rows = g.V().hasLabel('person')
    .project('name', 'email')
    .by('name')
    .by(__.coalesce(__.values('email'), __.constant(null)))
    .toList()
assert rows.find { it.name == 'Ada' }.email == 'ada@example.com'
assert rows.find { it.name == 'Ben' }.email == null
