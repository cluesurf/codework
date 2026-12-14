import groovy.transform.CompileStatic

@CompileStatic
int summarize() {
    def count = 42
    def scores = [1.5d, 2.5d]
    return count + scores.size()
}

assert summarize() == 44
println summarize()
