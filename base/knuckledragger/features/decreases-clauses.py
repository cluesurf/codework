import kdrag as kd
import kdrag.smt as smt

m, n, r = smt.Ints("m n r")
lex_lt = lambda m1, n1, m2, n2: smt.Or(m1 < m2, smt.And(m1 == m2, n1 < n2))

call_1_dec = kd.prove(smt.ForAll([m, n], smt.Implies(smt.And(m > 0, n == 0), lex_lt(m - 1, 1, m, n))))
call_2_dec = kd.prove(smt.ForAll([m, n], smt.Implies(smt.And(m > 0, n > 0), lex_lt(m, n - 1, m, n))))
call_3_dec = kd.prove(smt.ForAll([m, n, r], smt.Implies(smt.And(m > 0, n > 0), lex_lt(m - 1, r, m, n))))


def ack(a: int, b: int) -> int:
    if a == 0:
        return b + 1
    if b == 0:
        return ack(a - 1, 1)
    return ack(a - 1, ack(a, b - 1))


assert ack(2, 2) == 7
