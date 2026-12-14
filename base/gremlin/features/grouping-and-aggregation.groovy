def graph = TinkerGraph.open()
def g = graph.traversal()
[['Eng', 100], ['Eng', 140], ['Ops', 90], ['Ops', 110]].each { dept, pay ->
    g.addV('staff').property('department', dept).property('salary', pay).iterate()
}

def grouped = g.V().hasLabel('staff')
    .group().by('department')
    .by(__.project('headcount', 'totalSalary')
        .by(__.count(Scope.local))
        .by(__.unfold().values('salary').sum()))
    .unfold()
    .filter { (it.get().value['totalSalary'] as int) > 200 }
    .toList()
assert grouped.size() == 1 && grouped[0].key == 'Eng' && grouped[0].value == [headcount: 2L, totalSalary: 240]
