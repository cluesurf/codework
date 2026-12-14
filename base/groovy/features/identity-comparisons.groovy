import groovy.transform.EqualsAndHashCode

@EqualsAndHashCode
class Node {
    final int value
    Node(int value) { this.value = value }
}

def first = new Node(1)
def second = new Node(1)
def same = first

// Groovy also provides the === identity operator in Groovy 3+.
assert first == second
assert first.is(same)
assert !first.is(second)
println([first == second, first.is(same), first.is(second)])
