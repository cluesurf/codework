# Interactive session using Boo's standard REPL (`booish`):
# >>> x = 21
# 21
# >>> x * 2
# 42
import Boo.Lang.Interpreter

interpreter = InteractiveInterpreter()
interpreter.Eval("x = 21")
interpreter.Eval("result = x * 2")
print(interpreter.GetValue("result"))  # 42
