import static java.lang.Math.min
import static java.lang.Math.max

assert min(3, 7) == 3
assert max(3, 7) == 7
// abs(-3) // unbound method error: abs was not imported
println([min(3, 7), max(3, 7)])
