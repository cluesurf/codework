# Interactive session: python3
# >>> x = 21
# >>> x * 2
# 42
import code

session = code.InteractiveInterpreter()
session.runsource("x = 21")
session.runsource("print(x * 2)")
