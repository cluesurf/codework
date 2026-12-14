import kdrag as kd
import kdrag.smt as smt

n = smt.Int("n")
lemma = kd.Lemma(smt.ForAll([n], n + 0 == n))
x = lemma.fix()
lemma.auto()
add_zero = lemma.qed()

assert add_zero.thm.eq(smt.ForAll([n], n + 0 == n))
