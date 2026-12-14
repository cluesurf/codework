import groovy.transform.CompileStatic

@CompileStatic
int sumDoubled() {
    def numbers = [1, 2, 3]
    def doubled = numbers.collect { it * 2 }
    def total = 0
    for (item in doubled) {
        total += item
    }
    return total
}

assert sumDoubled() == 12
println sumDoubled()
