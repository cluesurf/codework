import groovy.transform.CompileStatic

@CompileStatic
int describeAny(Object obj) {
    switch (obj) {
        case Integer:
            int n = (Integer) obj
            return n * 2
        case String:
            String s = (String) obj
            return s.length()
        default:
            return 0
    }
}

assert describeAny(21) == 42
assert describeAny('hello') == 5
assert describeAny(true) == 0
println([describeAny(21), describeAny('hello'), describeAny(true)])
