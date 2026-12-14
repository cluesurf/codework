import kdrag as kd
import kdrag.smt as smt

n, m = smt.Ints("n m")
v = smt.Const("v", smt.SeqSort(smt.IntSort()))
is_vec = lambda length, seq: smt.Length(seq) == length

transport = kd.prove(
    smt.ForAll(
        [n, m, v],
        smt.Implies(smt.And(n == m, is_vec(n, v)), is_vec(m, v)),
    )
)
assert transport.thm.is_forall()
