from fractions import Fraction
import kdrag as kd
import kdrag.smt as smt

sum_frac = Fraction(1, 3) + Fraction(1, 6)
prod_frac = Fraction(2, 3) * Fraction(9, 4)

thm = kd.prove(smt.And(smt.Q(1, 3) + smt.Q(1, 6) == smt.Q(1, 2), smt.Q(2, 3) * smt.Q(9, 4) == smt.Q(3, 2)))
assert sum_frac == Fraction(1, 2)
assert prod_frac == Fraction(3, 2)
assert thm.thm.is_and()
