address = """Line 1
Line 2"""

lines = address.split("\n")
assert len(lines) == 2
assert lines[0] == "Line 1"
assert lines[1] == "Line 2"
