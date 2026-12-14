import groovy.transform.Field

@Field int base = 10
@Field Closure<Integer> addBase = { int x -> x + base }

int callWithShadow() {
    int base = 100
    return addBase(5)
}

assert callWithShadow() == 15
println callWithShadow()
