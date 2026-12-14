import kdrag as kd
import kdrag.smt as smt

a, b = smt.Ints("a b")
max_nat_spec = kd.define("max_nat", [a, b], smt.If(a >= b, a, b))
max_ge_left = kd.prove(
    smt.ForAll([a, b], smt.Implies(smt.And(a >= 0, b >= 0), max_nat_spec(a, b) >= a)),
    by=[max_nat_spec.defn],
)


# Extracted executable Python function with proof terms erased.
def max_nat(x: int, y: int) -> int:
    return x if x >= y else y


assert max_nat(7, 3) == 7
assert max_nat(2, 9) == 9
