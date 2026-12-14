import kdrag as kd
import kdrag.smt as smt

n, i, total = smt.Ints("n i total")
inv = lambda idx, tot: smt.And(0 <= idx, idx <= n, 2 * tot == idx * (idx - 1))

init_ok = kd.prove(smt.ForAll([n], smt.Implies(n >= 0, inv(0, 0))))
step_ok = kd.prove(smt.ForAll([n, i, total], smt.Implies(smt.And(inv(i, total), i < n), inv(i + 1, total + i))))
exit_ok = kd.prove(smt.ForAll([n, i, total], smt.Implies(smt.And(inv(i, total), smt.Not(i < n)), 2 * total == n * (n - 1))))


def sum_up_to(limit: int) -> int:
    idx, acc = 0, 0
    while idx < limit:
        acc += idx
        idx += 1
    return acc


assert sum_up_to(5) == 10
