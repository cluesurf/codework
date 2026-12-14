import groovy.transform.CompileStatic

@CompileStatic
int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity
}

// lineTotal('15', 3) // compile error under @CompileStatic
assert lineTotal(15, 3) == 45
println lineTotal(15, 3)
