address = """Line 1
Line 2"""

assert address == "Line 1\nLine 2"
assert address.splitlines() == ["Line 1", "Line 2"]
