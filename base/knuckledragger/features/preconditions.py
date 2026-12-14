import kdrag as kd
import kdrag.smt as smt

a, b = smt.Ints("a b")
safe_div = kd.define("safe_div", [a, b], a / b)

requires_nonzero = lambda denom: denom != 0
guarded = kd.prove(
    smt.ForAll([a, b], smt.Implies(requires_nonzero(b), safe_div(a, b) * b + (a % b) == a)),
    by=[safe_div.defn],
)

unguarded = smt.Solver()
unguarded.add(b == 0, requires_nonzero(b))
assert unguarded.check() == smt.unsat
