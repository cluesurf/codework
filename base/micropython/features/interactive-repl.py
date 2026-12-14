# MicroPython interactive REPL (serial via `mpremote repl` or `micropython`):
# >>> x = 21
# >>> x * 2
# 42
def repl_input(lines):
    namespace = {}
    last_value = None
    for line in lines:
        try:
            last_value = eval(line, namespace)
        except SyntaxError:
            exec(line, namespace)
    return last_value


print(repl_input(["x = 21", "x * 2"]))
