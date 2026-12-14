# math.pro defines square(x) and isolates its test submodule behind CONFIG
defineReplace(square) {
    x = $$1
    result = 0
    for(i, 1..$$x): result = $$num_add($$result, $$x)
    return($$result)
}

# Submodule runs only when invoked via: qmake CONFIG+=math_test
CONFIG(math_test) {
    equals($$square(4), 16): message("math::test passed: square(4) = 16")
}
