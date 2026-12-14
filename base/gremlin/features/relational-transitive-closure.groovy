def graph = TinkerGraph.open()
def g = graph.traversal()
def a = g.addV('node').property('name', 'A').next()
def b = g.addV('node').property('name', 'B').next()
def c = g.addV('node').property('name', 'C').next()
def d = g.addV('node').property('name', 'D').next()
g.addE('next').from(a).to(b).iterate()
g.addE('next').from(b).to(c).iterate()
g.addE('next').from(c).to(d).iterate()

def reachable = g.V().has('name', 'A').repeat(__.out('next')).emit().values('name').dedup().toList()
boolean hasCycle = g.V().as('start').repeat(__.out('next')).until(__.where(P.eq('start'))).hasNext()
assert reachable == ['B', 'C', 'D'] && !hasCycle
