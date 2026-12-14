import kdrag as kd
import kdrag.smt as smt

n, d = smt.Ints("n d")
NonZero = kd.define("NonZero", [d], d != 0)
divide = kd.define("divide", [n, d], n / d)

safe_div_thm = kd.prove(
    smt.ForAll([n, d], smt.Implies(NonZero(d), divide(n, d) * d + (n % d) == n)),
    by=[NonZero.defn, divide.defn],
)
example_thm = kd.prove(smt.And(NonZero(4), divide(20, 4) == 5), by=[NonZero.defn, divide.defn])
assert safe_div_thm.thm.is_forall()
assert example_thm.thm.is_and()
