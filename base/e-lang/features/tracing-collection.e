def makeNode(label :String, var next) {
    return def node {
        to label() :String { return label }
        to next() { return next }
        to setNext(n) { next := n }
    }
}

def tail := makeNode("tail", null)
def middle := makeNode("middle", tail)
def head := makeNode("head", middle)

{
    def orphanA := makeNode("A", null)
    def orphanB := makeNode("B", orphanA)
    orphanA.setNext(orphanB)
}
# orphanA <-> orphanB are unreachable and reclaimed by JVM tracing GC.
println(`${head.label()} -> ${head.next().label()} -> ${head.next().next().label()}`)
