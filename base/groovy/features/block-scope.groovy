import groovy.transform.Field

@Field int total = 10

List<Integer> blockScopeDemo() {
    int innerTotal = 0
    if (true) {
        int total = 25
        innerTotal = total
    }
    return [innerTotal, total]
}

assert blockScopeDemo() == [25, 10]
println blockScopeDemo()
