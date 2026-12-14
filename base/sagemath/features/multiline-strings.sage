address = """Line 1
Line 2"""

lines = address.splitlines()
assert len(lines) == 2
assert lines == ["Line 1", "Line 2"]
print(len(lines), lines)
