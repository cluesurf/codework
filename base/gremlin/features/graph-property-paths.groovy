def graph = TinkerGraph.open()
def g = graph.traversal()
def ada = g.addV('person').property('name', 'Ada').next()
def ben = g.addV('person').property('name', 'Ben').next()
def cam = g.addV('person').property('name', 'Cam').next()
def dee = g.addV('person').property('name', 'Dee').next()
g.addE('manages').from(ada).to(ben).iterate()
g.addE('manages').from(ben).to(cam).iterate()
g.addE('manages').from(cam).to(dee).iterate()

def reports = g.V().has('person', 'name', 'Ada')
    .repeat(__.out('manages')).emit()
    .values('name').toList()
assert reports == ['Ben', 'Cam', 'Dee']
