import kdrag as kd
import kdrag.smt as smt

x = smt.Int("x")
abs_val = kd.define("abs_val", [x], smt.If(x >= 0, x, -x))

postcondition = kd.prove(
    smt.ForAll([x], smt.And(abs_val(x) >= 0, smt.Or(abs_val(x) == x, abs_val(x) == -x))),
    by=[abs_val.defn],
)
assert postcondition.thm.is_forall()
