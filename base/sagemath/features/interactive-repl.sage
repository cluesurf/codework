# Interactive SageMath REPL session: sage
# sage: x = 21
# sage: x * 2
# 42
from sage.repl.preparse import preparse

session = {}
exec(preparse("x = 21"), globals(), session)
result = eval(preparse("x * 2"), globals(), session)

assert result == 42
print(result)
