from kdrag import prove
from kdrag.smt import IntVal

total = 6 * 7
prove(IntVal(total) == IntVal(42))
print(total)
