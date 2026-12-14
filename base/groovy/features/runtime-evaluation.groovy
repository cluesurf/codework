import groovy.util.Eval

int product = Eval.me('6 * 7') as int
int mixed = new GroovyShell().evaluate('10 + 5 * 2') as int

assert product == 42
assert mixed == 20
println([product, mixed])
