greeting = "Hello, \"world\"\n"

assert len(greeting) == 15
assert greeting.endswith("\n")
assert '"world"' in greeting
print(repr(greeting), len(greeting))
