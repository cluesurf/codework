// Groovy 3+ treats 'var' as a contextual keyword: it introduces a type-inferred
// local variable while remaining legal as an ordinary identifier name.
int contextualDemo(int input) {
    var var = input
    var factor = 2
    return var * factor
}

assert contextualDemo(5) == 10
println contextualDemo(5)
