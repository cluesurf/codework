import groovy.transform.CompileStatic

@CompileStatic
<T extends Comparable<T>> T largest(T first, T second) {
    return first.compareTo(second) >= 0 ? first : second
}

class Token {}

// largest(new Token(), new Token()) // compile error: Token does not satisfy Comparable
assert largest(7, 12) == 12
assert largest('apple', 'pear') == 'pear'
println([largest(7, 12), largest('apple', 'pear')])
