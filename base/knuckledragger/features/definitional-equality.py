import kdrag as kd
import kdrag.smt as smt

seq_a = smt.Concat(smt.Unit(smt.IntVal(1)), smt.Unit(smt.IntVal(2)))
seq_b = smt.Unit(smt.IntVal(3))
seq_all = smt.Concat(smt.Unit(smt.IntVal(1)), smt.Unit(smt.IntVal(2)), smt.Unit(smt.IntVal(3)))

arith_refl = kd.prove(smt.IntVal(2) + smt.IntVal(3) == smt.IntVal(5))
append_refl = kd.prove(smt.Concat(seq_a, seq_b) == seq_all)

assert arith_refl.thm.eq(smt.IntVal(2) + smt.IntVal(3) == smt.IntVal(5))
assert append_refl.thm.eq(smt.Concat(seq_a, seq_b) == seq_all)
